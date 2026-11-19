#########################################################
#### Code written by Rebecca Runting & Felipe Suarez ####
#### Version 1:  26-05-2019       #######################
#### Version 2:  30-09-2019       #######################
#########################################################

library(tidyverse)
library(dplyr)
library(Matrix)
library(wordspace)
library(raster)
library(gdistance)
library(reshape2)

load("C:\\Users\\rrunting\\Dropbox\\3_CoAuthor\\LandscapeContext\\lscape.RData") #The simulated landscape is a continuous image with values from 0 to 1
lscape <- lscape
res <- 200 # cell resolution = 200m

#We will define that this landscape has 30% of green areas (supply cells) and 70% of urban (demand) areas:
#Supply:  values >= 0.7 (the higher the value, the higher is the supply capacity)
#Demand: values 0 - 0.69 (the lower the value, the higher is the demand amount. So the complement (1-x) will be taken to maintain the logic that the higher the value, the higher the supply, the lower the demand)
#Here there is no cell providing supply and requiring demand at the same time (so only S and D cells, no SD cells).
CC <- 10 #Carrying capacity
Lsupply <- lscape * (lscape >= 0.7) * CC
Lsupply0 <- Lsupply
Lsupply0[is.na(Lsupply0)] <- 0
Ldemand <- (lscape * (lscape < 0.7))
Ldemand[Ldemand == 0] <- NA
Ldemand <- 1 - Ldemand
Ldemand0 <- Ldemand
Ldemand0[is.na(Ldemand0)] <- 0


#Proximity effect - extent of the flow of people to green areas:
#  -	Proximity A: 3-5 minutes walk = 400 m from homes (small local parks) - no distance decay
proxA <- 400
#  -	Proximity B: 15 minutes walk = 1.2 km (district parks) - distance decay (assume an exponential decay)
proxB <- 1200
Decay <- 0.0055 # decay parameter

# ============================== Reference Scenario ==========================================================
# Proximity A | No Edge Effect | No Area Effect
# show supply, demand, flow (cumulative), provision

# this function calculates the flow for each cell based on the distance of the supply cells
Prox.A <- function(
  s, #matrix representing the demand landscape
  res #resolution of each cell in meters (e.g. 30 X 30m)
) {
  #create raster with values of NA
  r1 <- raster(
    ncol = dim(s)[2],
    nrow = dim(s)[1],
    xmn = 0,
    xmx = dim(s)[2],
    ymn = 0,
    ymx = dim(s)[1]
  )
  r1[] <- NA # Assign NoData values to all pixels
  crs(r1) <- CRS("+proj=utm +zone=56 +datum=WGS84")
  spoint <- setNames(melt(s), c('X', 'Y', 'supply'))
  spointlist <- which(spoint$supply > 0)
  i <- 0
  for (x in spointlist) {
    r1[x] <- 1
    dist1 <- distance(r1)
    dist1[dist1 == Inf] <- NA
    dist2 <- ((dist1 * res) < proxA) * spoint[x, "supply"]
    if (i == 0) {
      dist.cum <- dist2
    }
    dist.cum <- dist.cum + dist2
    r1[x] <- NA
    i <- i + 1
  }
  return(dist.cum)
}

# flow and provision. (supply and demand as per input)

flow.ref <- as.matrix(Prox.A(Ldemand, res))
prov.ref <- as.matrix(flow.ref)
prov.ref[which(prov.ref > Lsupply0)] <- Lsupply0[which(prov.ref > Lsupply0)] # Cap: cell cannot recieve more than the demand in that cell

# ============================== Proximity Scenario ==========================================================
# Proximity B | No Edge Effect | No Area Effect
# show supply, demand, flow (cumulative), provision

# this function calculates the flow for each cell based on the distance of the supply cells
Prox.B <- function(
  s, #matrix representing the demand landscape
  res #resolution of each cell in meters (e.g. 30 X 30m)
) {
  #create raster with values of NA
  r1 <- raster(
    ncol = dim(s)[2],
    nrow = dim(s)[1],
    xmn = 0,
    xmx = dim(s)[2],
    ymn = 0,
    ymx = dim(s)[1]
  )
  r1[] <- NA # Assign NoData values to all pixels
  crs(r1) <- CRS("+proj=utm +zone=56 +datum=WGS84")
  spoint <- setNames(melt(s), c('X', 'Y', 'supply'))
  spointlist <- which(spoint$supply > 0)
  i <- 0
  for (x in spointlist) {
    r1[x] <- 1
    dist1 <- distance(r1)
    dist1[dist1 == Inf] <- NA
    dist2 <- ((dist1 * res) < proxA) * spoint[x, "supply"]
    dist_r <- ((dist1 * res) >= proxA) * ((dist1 * res) < proxB)
    dist3 <- spoint[x, "supply"] *
      (exp(-((dist1 * res) - proxA) * Decay)) *
      dist_r
    dist <- dist2 + dist3
    if (i == 0) {
      dist.cum <- dist
    }
    dist.cum <- dist.cum + dist
    r1[x] <- NA
    i <- i + 1
  }
  return(dist.cum)
}

# flow and provision. (supply and demand as per input)
flow.prox <- as.matrix(Prox.B(Ldemand, res))
prov.prox <- as.matrix(flow.prox)
prov.prox[which(prov.prox > Lsupply0)] <- Lsupply0[which(prov.prox > Lsupply0)] # Cap: cell cannot recieve more than the demand in that cell


# ============================== Edge Effect Scenario ==========================================================
# Proximity A | Edge Effect | No Area Effect
# show supply, demand, flow (cumulative), provision

# this function calculates edge effect for supply cells
# used an appoximate parametrisation of equation biomass = y-y2*exp(-y3*distance)
# distance in km. Equation from pantropical forests in Chaplin-Kramer et al. 2015. Degradation in carbon stocks near tropical forest edges. Nat. Commun. 6, 10158. https://doi.org/10.1038/ncomms10158
Edge.Effect <- function(
  s, #matrix representing the supply landscape
  res #resolution of each cell in meters (e.g. 30 X 30m)
) {
  #create raster NA where supply, 1 where no supply (to calc edge)
  supr <- raster(
    ncol = dim(s)[2],
    nrow = dim(s)[1],
    xmn = 0,
    xmx = dim(s)[2],
    ymn = 0,
    ymx = dim(s)[1]
  )
  supr[] <- s # Assign supply values to all pixels
  crs(supr) <- CRS("+proj=utm +zone=56 +datum=WGS84")
  sr <- supr <= 0
  sr[sr == 0] <- NA
  edgedist <- distance(sr) * res
  edgeras <- 100 - 40 * exp(-1.01 * (edgedist / 1000)) #equation from source above
  return((edgeras / 100) * supr)
}

# supply, flow and provision. (demand as per input)
supply.edge <- as.matrix(Edge.Effect(Lsupply, res))
flow.edge <- as.matrix(Prox.A(Ldemand, res))
prov.edge <- flow.edge
prov.edge[which(prov.edge > supply.edge)] <- supply.edge[which(
  prov.edge > supply.edge
)] # Cap: cell cannot recieve more than the demand in that cell


# ============================== Area Effect Scenario ==========================================================
# Proximity A | No Edge Effect | Area Effect
# show supply, demand, flow (cumulative), provision

# this function calculates area effect for supply cells using the species-area relationship supply = c A^z
Area.Effect <- function(
  s, #matrix representing the supply landscape
  res #resolution of each cell in meters (e.g. 30 X 30m)
) {
  #create raster NA where supply, 1 where no supply (to calc edge)
  supr <- raster(
    ncol = dim(s)[2],
    nrow = dim(s)[1],
    xmn = 0,
    xmx = dim(s)[2],
    ymn = 0,
    ymx = dim(s)[1]
  )
  supr[] <- s # Assign supply values to all pixels
  crs(supr) <- CRS("+proj=utm +zone=56 +datum=WGS84")
  sr <- supr > 0
  rg <- clump(sr)
  count1 <- as.data.frame(freq(rg))
  count2 <- na.omit(count1)
  count2$area <- count2$count * res * res
  count2$sa <- (22 / (res) / CC) * count2$area^0.3 # constant may need to be calibrated if resolution changes
  if ((max(count2$sa) > 1) || (max(count2$sa) < 0.9)) {
    print(
      "constant in supply = c A^z need to be calibration. All must be <1 (with max close to 1)"
    )
  }
  # map area adjustment back to raster.
  # matrix of reclassification values
  c_mat <- cbind(count2$value, count2$sa)
  sarea <- reclassify(rg, c_mat)
  return(sarea * supr)
}

# supply, flow and provision. (demand as per input)
supply.area <- as.matrix(Area.Effect(Lsupply, res))
supply.area[is.na(supply.area)] <- 0
flow.area <- as.matrix(Prox.A(Ldemand, res))
prov.area <- flow.area
prov.area[which(prov.area > supply.area)] <- supply.area[which(
  prov.area > supply.area
)] # Cap: cell cannot recieve more than the demand in that cell


# ============================== All Effects Scenario ==========================================================
# Proximity B | Edge Effect | Area Effect
# show supply, demand, flow (cumulative), provision

# this function calculates area effect for supply cells using the species-area relationship supply = c A^z
# does not multiple by supply at the end.
Simple.Area.Effect <- function(
  s, #matrix representing the supply landscape
  res #resolution of each cell in meters (e.g. 30 X 30m)
) {
  #create raster NA where supply, 1 where no supply (to calc edge)
  supr <- raster(
    ncol = dim(s)[2],
    nrow = dim(s)[1],
    xmn = 0,
    xmx = dim(s)[2],
    ymn = 0,
    ymx = dim(s)[1]
  )
  supr[] <- s # Assign supply values to all pixels
  crs(supr) <- CRS("+proj=utm +zone=56 +datum=WGS84")
  sr <- supr > 0
  rg <- clump(sr)
  count1 <- as.data.frame(freq(rg))
  count2 <- na.omit(count1)
  count2$area <- count2$count * res * res
  count2$sa <- (22 / (res) / CC) * count2$area^0.3 # constant may need to be calibrated if resolution changes
  if ((max(count2$sa) > 1) || (max(count2$sa) < 0.9)) {
    print(
      "constant in supply = c A^z need to be calibration. All must be <1 (with max close to 1)"
    )
  }
  # map area adjustment back to raster.
  # matrix of reclassification values
  c_mat <- cbind(count2$value, count2$sa)
  sarea <- reclassify(rg, c_mat)
  return(sarea)
}

# supply, flow and provision. (demand as per input)
supply.all <- as.matrix(Edge.Effect(Lsupply, res)) *
  as.matrix(Simple.Area.Effect(Lsupply, res))
supply.all[is.na(supply.all)] <- 0
flow.all <- as.matrix(Prox.B(Ldemand, res))
prov.all <- flow.all
prov.all[which(prov.all > supply.all)] <- supply.all[which(
  prov.all > supply.all
)] # Cap: cell cannot recieve more than the demand in that cell
