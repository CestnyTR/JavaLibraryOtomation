/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tr.isparta.edu.Services;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.text.DateFormat;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.swing.DefaultComboBoxModel;
import javax.swing.JOptionPane;
import javax.swing.table.DefaultTableModel;
import tr.isparta.edu.DAL.Kitap;
import tr.isparta.edu.DAL.YuksekLisansKitap;
import java.text.SimpleDateFormat;

import java.util.Date;
import java.util.concurrent.TimeUnit;

/**
 *
 * @author drhal
 */
public class YuksekLisansKitapService {
    public void Ekleme(String ISBNo, String ad,int sayfaSayisi, int kitapYazarID, int kitapTurID ,String AlimTarih ){
        String query = "insert into YuksekLisansKitap(ISBNo, Ad,SayfaSayisi,KitapYazarID,KitapTurID,AlimTarih) values(?,?,?,?,?,?) ";
        
         Connection con=new DBConnector().BaglantiGetir();
        try {
            Statement stm = (Statement) con.createStatement();
            PreparedStatement preparedStmt=con.prepareStatement(query);
            preparedStmt.setString(1, ISBNo);
            preparedStmt.setString(2, ad);
            preparedStmt.setInt(3, sayfaSayisi);
            preparedStmt.setInt(4, kitapYazarID);
            preparedStmt.setInt(5, kitapTurID);
            preparedStmt.setString(6, AlimTarih);

            
            preparedStmt.execute();
        } catch (SQLException ex) {
            Logger.getLogger(KitapService.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    
    public void Tarih(String AlimTarih){
        SimpleDateFormat sdf=new SimpleDateFormat("yyyy/MM/dd");
        Date date=null;
        try {
            date=sdf.parse(AlimTarih);
        } catch (ParseException ex) {
            Logger.getLogger(YuksekLisansKitapService.class.getName()).log(Level.SEVERE, null, ex);
        }
        long verilenTarih=date.getTime();
        long fark= Long.parseLong(AlimTarih) - verilenTarih;
        long farkGn=TimeUnit.DAYS.toDays(fark);
        System.out.println(farkGn);
        
    }
     public void Silme(int ID){
    
        String query = "delete from YuksekLisansKitap WHERE ID=?";
        
        Connection con=new DBConnector().BaglantiGetir();
        try {
            Statement stm = (Statement) con.createStatement();
            PreparedStatement preparedStmt=con.prepareStatement(query);
            preparedStmt.setInt(1,ID);
            
            preparedStmt.execute();            
        } catch (SQLException ex) {
            Logger.getLogger(KitapService.class.getName()).log(Level.SEVERE, null, ex);
        }
     }
     
     public DefaultTableModel Getir(DefaultTableModel model){
         
         model.getDataVector().removeAllElements();
         Statement stmt=null;   
         String sorgu="select ID,ISBNo, Ad,SayfaSayisi,KitapYazarID,KitapTurID,AlimTarih from YuksekLisansKitap ";
         
         
          Connection con=new DBConnector().BaglantiGetir();
        try {
            stmt=con.createStatement();
            ResultSet rs=stmt.executeQuery(sorgu);
            
            while(rs.next()){
                  int ID=rs.getInt(1);
                  String ISBNo=rs.getString(2);
                  String ad=rs.getString(3);
                  int sayfaSayisi=rs.getInt(4);
                  int kitapYazarID=rs.getInt(5);
                  int kitapTurID=rs.getInt(6);
                  String AlimTarih=rs.getString(7);
                  
                  
                  String kitapYazarAdSoyad=new KitapYazarService().GetKitapYazarByID(kitapYazarID, con, stmt);
                  String kitapTurAdi=new KitapTurService().GetKitapTurByID(kitapTurID, con, stmt);
                  
                  model.addRow(new Object[]{ID,ISBNo,ad,sayfaSayisi,kitapYazarAdSoyad,kitapTurAdi,AlimTarih});
                  
            }
        } catch (SQLException ex) {
            Logger.getLogger(KitapService.class.getName()).log(Level.SEVERE, null, ex);
        }
          finally{
            try{
               if(stmt!=null){
                  stmt.close();
               }
            }catch(SQLException ex){
                ex.printStackTrace();
            }
        } 
         
         return model;        
          
     }
     
     public ArrayList<YuksekLisansKitap> Yukle(DefaultComboBoxModel model) {
         model.removeAllElements();
         model.addElement(new Mesajlar().SeciminiziYapiniz());
         Statement stmt=null;
         String sorgu="select ID,ISBNo, Ad,SayfaSayisi,KitapYazarID,KitapTurID,AlimTarih from YuksekLisansKitap ";
         ArrayList<YuksekLisansKitap> kitapListesi=new ArrayList<>();
         
              Connection con=new DBConnector().BaglantiGetir();
        try {
            stmt=con.createStatement();
            ResultSet rs=stmt.executeQuery(sorgu);              
            YuksekLisansKitap kitap;
            int sayac=0;
            while(rs.next()){
                  int ID=rs.getInt(1);
                  String ISBNo=rs.getString(2);
                  String ad=rs.getString(3);
                  int sayfaSayisi=rs.getInt(4);
                  int kitapYazarID=rs.getInt(5);
                  int kitapTurID=rs.getInt(6);
                  String AlimTarih=rs.getString(7);
          
                  
                  kitap=new YuksekLisansKitap(ID,ISBNo,ad,sayfaSayisi,kitapYazarID,kitapTurID,AlimTarih);
                  
                  kitapListesi.add(kitap);
                  
                  model.addElement(ad);
            }
            
        } catch (SQLException ex) {
            Logger.getLogger(KitapService.class.getName()).log(Level.SEVERE, null, ex);
        }
        return kitapListesi;
     }
     
     public int GetID(ArrayList<Kitap> kitapListesi,int index){
         Kitap kitap= kitapListesi.get(index);        
         return kitap.getID();
     }
     
     public int[] GetKitapYazarTurByID(int ID){
          int[] kitapYazarTur=new int[2];
          
         Statement stmt=null;
         String sorgu="select KitapYazarID,KitapTurID from YuksekLisansKitap WHERE ID=? ";
         ArrayList<Kitap> kitapListesi=new ArrayList<>();
         
         
         Connection con=new DBConnector().BaglantiGetir();
        try {
            stmt=con.createStatement();
            PreparedStatement preparedStmt=con.prepareStatement(sorgu);
            preparedStmt.setInt(1,ID);
            
             ResultSet rs=preparedStmt.executeQuery();
             Kitap kitap;
             
             if(rs.next()){
                  int kitapYazarID=rs.getInt(1);
                  int kitapTurID=rs.getInt(2);
                  kitapYazarTur[0]=kitapYazarID;
                  kitapYazarTur[1]=kitapTurID;                 
             }
        } catch (SQLException ex) {
            JOptionPane.showMessageDialog(null, ex.toString());
        }
              
         return kitapYazarTur;    
     }

         
}
