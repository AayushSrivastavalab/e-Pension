package com.pension.service;

import com.pension.entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.PersistenceUnit;
import jakarta.validation.constraints.Email;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.util.List;

@Component
public class UserService {

    @PersistenceUnit
    private EntityManagerFactory emf;


    public int saveUser(User user) {
//        String sql = """
//                INSERT INTO user_mast (NAME,to_char(DOB,'dd/mm/yyyy') , PHONE, EMAIL, ADDRESS, PASSWORD, ENT_DT, ENT_BY)
//                VALUES (:NAME, :DOB, :PHONE, :EMAIL, :ADDRESS, :PASSWORD, CURRENT_TIMESTAMP, :ENT_BY)
//                """;
        String sql = """
                INSERT INTO user_mast (NAME,DOB, PHONE, EMAIL, ADDRESS, PASSWORD, ENT_DT, ENT_BY) 
                VALUES (?, to_date(?,'dd/mm/yyyy'), ?, ?, ?, ?, CURRENT_TIMESTAMP, ?)
                """;
         BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        String encodedPassword = encoder.encode(user.getPsw());
        int i = 0;
        EntityManager em = null;
        try {
            em = emf.createEntityManager();
            em.getTransaction().begin();
            i = em.createNativeQuery(sql)
                    .setParameter(1, user.getFullname())
                    .setParameter(2, user.getDob())
                    .setParameter(3, user.getPhone())
                    .setParameter(4, user.getEmail())
                    .setParameter(5, user.getAddress())
                    .setParameter(6, encodedPassword)
                    .setParameter(7, user.getFullname())
                    .executeUpdate();
//            i = em.createNativeQuery(sql)
//                    .setParameter("NAME", user.getFullname())
//                    .setParameter("DOB", user.getDob())
//                    .setParameter("PHONE", user.getPhone())
//                    .setParameter("EMAIL", user.getEmail())
//                    .setParameter("ADDRESS", user.getAddress())
//                    .setParameter("PASSWORD", encodedPassword)
//                    .setParameter("ENT_BY", user.getFullname())
//                    .executeUpdate();
            if (i > 0) {
                System.out.println("Record inserted: " + i);
                em.getTransaction().commit();
            } else {
                System.out.println("Insert failed: " + i);
                em.getTransaction().rollback();
            }
        } catch (Exception e) {
            if (em != null && em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            e.printStackTrace();
        } finally {
            if (em != null) {
                em.close();
            }
        }
        return i;
    }

    public boolean loginUser(String email, String password) {
        String emailPattern = "^[A-Za-z0-9+_.-]+@(.+)$";
        String passwordPattern = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]{8,}$";

        if (email == null || !email.matches(emailPattern)) {
            System.out.println("Invalid email format");
            return false;
        }

        if (password == null || !password.matches(passwordPattern)) {
            System.out.println("Password does not meet the complexity requirement");
            return false;
        }

        String sql = "SELECT password FROM user_mast WHERE Email = ?";
        EntityManager em = null;
        try {
            em = emf.createEntityManager();
            String storedHashedPassword = (String) em.createNativeQuery(sql)
                    .setParameter(1, email)
                    .getSingleResult();

            BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
            if (encoder.matches(password, storedHashedPassword)) {
                return true;
            } else {
                System.out.println("password mismatch");
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (em != null) {
                em.close();
            }
        }
        return false;
    }
    public User getUserByEmail(String email) {
        String sql = "SELECT NAME, DOB, PHONE, EMAIL, ADDRESS FROM user_mast WHERE EMAIL = ?";
        EntityManager entityManager = null;
        User user = null;
        EntityManager em = null;
        try {
            em = emf.createEntityManager();
            Object[] result = (Object[]) em.createNativeQuery(sql).setParameter(1, email).getSingleResult();
            user = new User();
            user.setFullname((String) result[0]);
            user.setDob((result[1]).toString());
            user.setPhone((String) result[2]);
            user.setEmail((String) result[3]);
            user.setAddress((String) result[4]);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (em != null) em.close();
        }
        return user;


    }


}