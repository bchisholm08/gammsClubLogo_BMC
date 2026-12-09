# GAMMs Club logo in R 
# PLAN: create an artificial,  noisy dataset, create smooths fit at various basis dimensions (k), drawn in an R-package hexagon-style logo...

library(ggplot2)
library(mgcv)

set.seed(2026)

# create fake data 
n   <- 120
x   <- sort(runif(n, 0, 1))

# sin(2PIx): one full slow wave from [0, 1], has amplitude 1
# then modifcy sine wave with 0.5 * cos(5πx) gives us 2.5 faster cycles, with amplitude 0.5
f   <- function(x) sin(2 * pi * x) + 0.5 * cos(5 * pi * x)

# generate random noise 
y   <- f(x) + rnorm(n, sd = 0.35)

# build data frame 
dat <- data.frame(x, y)

# what k's # to plot? 
ks   <- c(3, 5, 8, 15, 30)

# grid data 
grid <- data.frame(x = seq(0, 1, length.out = 400))

# for GAMM, set fx = TRUE -> NOT penalized, so k alone sets the wiggle (see note below)
fits <- do.call(rbind, lapply(ks, function(k) {
  m <- gam(y ~ s(x, k = k, bs = "cr", fx = TRUE), data = dat)
  data.frame(x = grid$x, y = as.numeric(predict(m, grid)), k = k)
}
)
)

# set factor var 
fits$k <- factor(fits$k, levels = ks)

# rescale our data
resc <- function(v, from, to) (v - from[1]) / diff(from) * diff(to) + to[1]

x_box <- c(-0.62, 0.62)
y_box <- c(-0.36, 0.42)
y_rng <- range(c(dat$y, fits$y))

dat$xp  <- resc(dat$x,  c(0, 1), x_box)
dat$yp  <- resc(dat$y,  y_rng,   y_box)
fits$xp <- resc(fits$x, c(0, 1), x_box)
fits$yp <- resc(fits$y, y_rng,   y_box)

# draw hexagon
# ang <- ((90 + 60 * 0:5) * pi / 180)

hex <- data.frame(x = cos(((90 + 60 * 0:5) * pi / 180)), y = sin(((90 + 60 * 0:5) * pi / 180)))

# set a color palette we'll use 
backGrnd_col     <- "#1B1F3B"
border <- "#FFD166"
k_cols     <- setNames(c("#4CC9F0", "#7FD8BE", "#FFD166", "#F78C6B", "#EF476F"), ks)

basicGrey <- "#D9D9D9"


k_widths   <- setNames(c(1.6, 1.3, 1.1, 0.9, 0.7), ks)

ax0 <- c(x_box[1] - 0.04, y_box[1] - 0.06)   # axis origin

# draw our logo to one fig; p  

p <- ggplot() +
  # create shape 
  geom_polygon(data = hex, 
               aes(x, y), 
               fill = backGrnd_col, 
               colour = border, 
               linewidth = 2.75) +
  # draw X & Y axis
  geom_segment(aes(x = ax0[1], y = ax0[2], xend = x_box[2] + 0.05, yend = ax0[2]),
               colour = basicGrey, 
               linewidth = 0.75,
               arrow = arrow(length = unit(0.08, "inches"), type = "closed")) +
  geom_segment(aes(x = ax0[1], y = ax0[2], xend = ax0[1], yend = y_box[2] + 0.07),
               colour = basicGrey, 
               linewidth = 0.75,
               arrow = arrow(length = unit(0.08, "inches"), type = "closed")) +
  # x lab 
  annotate("text", x = x_box[2] + 0.05, y = ax0[2] - 0.05, label = "x",
           colour = basicGrey, 
           fontface = "italic", 
           size = 3.5) +
  # y lab 
  annotate("text", x = ax0[1] - 0.06, y = y_box[2] + 0.06, label = "y",
           colour = basicGrey, 
           fontface = "italic", 
           size = 3.5, angle = 90) +
  # plot data along with K smooths 
  geom_point(data = dat, aes(xp, yp), 
             colour = "white", 
             alpha = 0.30, 
             size = 1) +
  geom_line(data = fits, 
            aes(xp, yp, colour = k, linewidth = k),
            lineend = "round", 
            alpha = 0.95) +
  scale_colour_manual(values = k_cols, 
                      guide = "none") +
  scale_linewidth_manual(values = k_widths, 
                         guide = "none") +
  # k lines
  annotate("text", x = seq(-0.52, 0.52, length.out = length(ks)), y = -0.5,
           label = paste0("k = ", ks), 
           colour = k_cols, 
           size = 4,
           family = "mono", 
           fontface = "bold") +
   
    # formula 
  annotate("text", x = 0, y = -0.6, 
           label = "y ~ s(x, k)",
           colour = basicGrey, family = "mono", size = 4) +
    # title our fancy fig
  annotate("text", x = 0, y = 0.64, 
           label = "GAMMs Club",
           colour = border, fontface = "bold", size = 10) +
  coord_fixed(xlim = c(-0.9, 0.9), 
              ylim = c(-1.03, 1.03), 
              expand = FALSE) +
  # empty our fig space... & make transparent 
  theme_void() +
  theme(plot.background  = element_rect(fill = "transparent", colour = NA),
        panel.background = element_rect(fill = "transparent", colour = NA))

# print what we've done...
p

# save the fig in a high quality (and editable...) format. Can touch up in pptx 
svg_dev <- if (requireNamespace("svglite", quietly = TRUE)) svglite::svglite else grDevices::svg

ggsave("gamms_club_hex.svg", p, device = svg_dev,
       width = 4, height = 4.62, units = "in", bg = "transparent")