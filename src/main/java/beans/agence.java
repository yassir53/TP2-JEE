package beans;

import java.io.Serializable;

public class agence implements Serializable {
    private static final long serialVersionUID = 1L;

    private String nom;
    private String ville;
    private String codePostal;

    // Constructeur par défaut (obligatoire pour JavaBean)
    public agence() {
    }

    // Constructeur avec paramètres
    public agence(String nom, String ville, String codePostal) {
        this.nom = nom;
        this.ville = ville;
        this.codePostal = codePostal;
    }

    // Getters
    public String getNom() {
        return nom;
    }

    public String getVille() {
        return ville;
    }

    public String getCodePostal() {
        return codePostal;
    }

    // Setters
    public void setNom(String nom) {
        this.nom = nom;
    }

    public void setVille(String ville) {
        this.ville = ville;
    }

    public void setCodePostal(String codePostal) {
        this.codePostal = codePostal;
    }

    @Override
    public String toString() {
        return "Agence [nom=" + nom + ", ville=" + ville + ", codePostal=" + codePostal + "]";
    }
}