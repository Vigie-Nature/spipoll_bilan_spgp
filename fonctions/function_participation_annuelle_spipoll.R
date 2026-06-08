# participation_annuelle_spipoll
#
# fonction pour plotter la participation par an
# Observatoire Spipoll
# participation en nombre de collections et nombre de participants
# arguments debut et fin pour delimiter la periode


participation_annuelle_spipoll <- function(donnees, debut, fin) {
  options(encoding="UTF-8")
  
  participation_spipoll <-  donnees %>% 
    mutate(annee = year(collection_date)) %>%
    group_by(annee) %>%
    summarise(nb_collections=n_distinct(collection_id),
              nb_participants = n_distinct(user_id)) %>%
    filter(annee %in% c(debut:fin)) %>%
    ungroup()
  le_plot <- participation_spipoll %>%  
    ggplot() + 
    geom_col(aes(x=as.numeric(annee), 
                 y=nb_collections),
             size=1.2, fill = "#4D0059")+ 
    labs(title = "Participation annuelle\nNombre de collections\nSpipoll", 
         x = "Années", 
         y = "Nombre de collections",
         colour= "Année")+
    scale_y_continuous()+
    scale_x_continuous(breaks = seq(debut, 
                                    fin,
                                    1))+
    theme_bw()+
    theme(axis.text = element_text(size = 12), 
          title = element_text(size = 16))
  #This actually save the plot in a image
  ggsave(file="participation_annuelle_collections_spipoll.png", 
         plot=le_plot,
         width=10, 
         height=6,
         path="./visualisations")
  
  # Plot participation en nb de participants par an
  le_plot <- participation_spipoll %>%
    ggplot() + 
    geom_col(aes(x=as.numeric(annee), 
                 y=nb_participants),
             size=1.2, fill = "#D5002A")+ 
    labs(title = "Participation annuelle\nNombre de participants\nSpipoll", 
         x = "Années", 
         y = "Nombre de participants",
         colour= "Année")+
    scale_y_continuous()+
    scale_x_continuous(breaks = seq(debut, 
                                    fin,
                                    1))+
    theme_bw()+
    theme(axis.text = element_text(size = 12), 
          title = element_text(size = 16))
  #This actually save the plot in a image
  ggsave(file="participation_annuelle_participants_spipoll.png", 
         plot=le_plot,
         width=10, 
         height=6,
         path="./visualisations")
  readr::write_excel_csv(participation_spipoll, 
                         file = "./restitutions/participation_annuelle_spipoll.csv",delim = ";") 
  
}
