# participation_mensuelle_spipoll
#
# fonction pour plotter la participation par semaine sur les n dernières années
# Observatoire Spipoll
# participation en nombre de collections à la semaine
# nb_annee : entier définissant le nombre d'années à plotter


participation_mensuelle_spipoll <- function(donnees, nb_annee) {
  options(encoding="UTF-8")
  
  
  # Plot participation en nb de collections par mois
  participation_spipoll <- donnees %>% 
    mutate(mois = month(collection_date),
           annee = year(collection_date))%>%
    group_by(annee, mois)%>%
    summarise(nb_collections=n_distinct(collection_id),
              nb_participants = n_distinct(user_id))%>%
    ungroup() %>% 
    filter(annee %in% c((max(annee)-nb_annee):(max(annee)-1)))
  le_plot <- participation_spipoll %>%
    ggplot() + 
    geom_line(aes(x=as.numeric(mois), 
                  y=nb_collections,
                  col=as.factor(annee)),
              size=1.2)+ 
    labs(title = "Participation mensuelle\nNombre de collections\nSpipoll", 
         x = "Mois", 
         y = "Nombre de collections",
         colour= "Année")+
    scale_y_continuous()+
    scale_x_continuous(breaks = seq(0, 12, by = 1))+
    theme_bw()+
    theme(axis.text = element_text(size = 12), 
          title = element_text(size = 16),
          legend.position = c(0.85,0.80),
          legend.background = element_rect(fill = "white", color = "black"),
          legend.title=element_text(size=15),
          legend.text=element_text(size=12))
  #This actually save the plot in a image
  ggsave(file="participation_mensuelle_collections_spipoll.png", 
         plot=le_plot,
         width=10, 
         height=6,
         path="./visualisations")
  
  # Plot participation en nb de participants par mois
  le_plot <- participation_spipoll %>%
    ggplot() + 
    geom_line(aes(x=as.numeric(mois), 
                  y=nb_participants,
                  col=as.factor(annee)),
              size=1.2)+ 
    labs(title = "Participation mensuelle\nNombre de participants\nSpipoll", 
         x = "Mois", 
         y = "Nombre de participants",
         colour= "Année")+
    scale_y_continuous()+
    scale_x_continuous(breaks = seq(0, 12, by = 1))+
    theme_bw()+
    theme(axis.text = element_text(size = 12), 
          title = element_text(size = 16),
          legend.position = c(0.85,0.80),
          legend.background = element_rect(fill = "white", color = "black"),
          legend.title=element_text(size=15),
          legend.text=element_text(size=12))
  #This actually save the plot in a image
  ggsave(file="participation_mensuelle_participants_spipoll.png", 
         plot=le_plot,
         width=10, 
         height=6,
         path="./visualisations")
  #Write a csv file with the data
  readr::write_excel_csv(participation_spipoll, 
                         file = "./restitutions/participation_mensuelle_spipoll.csv",
                         delim = ";") 
  
}
