/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tr.isparta.edu.Arayuz;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

/**
 *
 * @author fahri
 */
public class MasterLicenseTest {
    
    public MasterLicenseTest() {
    }
    
    @BeforeAll
    public static void setUpClass() {
    }
    
    @AfterAll
    public static void tearDownClass() {
    }
    
    @BeforeEach
    public void setUp() {
    }
    
    @AfterEach
    public void tearDown() {
    }

    /**
     * Test of Listele method, of class MasterLicense.
     */
    @Test
    public void testListele() {
        System.out.println("Listele");
        MasterLicense instance = new MasterLicense();
        instance.Listele();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of AlListele method, of class MasterLicense.
     */
    @Test
    public void testAlListele() {
        System.out.println("AlListele");
        MasterLicense instance = new MasterLicense();
        instance.AlListele();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of Temizle method, of class MasterLicense.
     */
    @Test
    public void testTemizle() {
        System.out.println("Temizle");
        MasterLicense instance = new MasterLicense();
        instance.Temizle();
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of Tarih method, of class MasterLicense.
     */
    @Test
    public void testTarih() {
        System.out.println("Tarih");
        String AlimTarih = "";
        MasterLicense instance = new MasterLicense();
        instance.Tarih(AlimTarih);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }

    /**
     * Test of main method, of class MasterLicense.
     */
    @Test
    public void testMain() {
        System.out.println("main");
        String[] args = null;
        MasterLicense.main(args);
        // TODO review the generated test code and remove the default call to fail.
        fail("The test case is a prototype.");
    }
    
}
