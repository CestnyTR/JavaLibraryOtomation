/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tr.isparta.edu.DAL;

import java.util.Date;

/**
 *
 * @author drhal
 */
public class YuksekLisansKitap {

    public int ID;
    public String ISBNo;
    public String Ad;
    public int SayfaSayisi;
    public int KitapYazarID;
    public int KitapTurID;
    private String AlimTarih;

    
        public YuksekLisansKitap() {
    }

    public YuksekLisansKitap(int ID, String ISBNo, String ad, int sayfaSayisi, int kitapYazarID, int kitapTurID, String AlimTarih) {
           this.ID = ID;
        this.ISBNo = ISBNo;
        this.Ad = Ad;
        this.SayfaSayisi = SayfaSayisi;
        this.KitapYazarID = KitapYazarID;
        this.KitapTurID = KitapTurID;
        this.AlimTarih=AlimTarih;         
    }
    /**
     * @return the AlimTarih
     */
    public String getAlimTarih() {
        return AlimTarih;
    }

    /**
     * @param AlimTarih the AlimTarih to set
     */
    public void setAlimTarih(String AlimTarih) {
        this.AlimTarih = AlimTarih;
    }
 

    public int getID() {
        return ID;
    }

    public void setID(int ID) {
        this.ID = ID;
    }

    public String getISBNo() {
        return ISBNo;
    }

    public void setISBNo(String ISBNo) {
        this.ISBNo = ISBNo;
    }

    public String getAd() {
        return Ad;
    }

    public void setAd(String Ad) {
        this.Ad = Ad;
    }

    public int getSayfaSayisi() {
        return SayfaSayisi;
    }

    public void setSayfaSayisi(int SayfaSayisi) {
        this.SayfaSayisi = SayfaSayisi;
    }

    public int getKitapYazarID() {
        return KitapYazarID;
    }

    public void setKitapYazarID(int KitapYazarID) {
        this.KitapYazarID = KitapYazarID;
    }

    public int getKitapTurID() {
        return KitapTurID;
    }

    public void setKitapTurID(int KitapTurID) {
        this.KitapTurID = KitapTurID;
    }
}
