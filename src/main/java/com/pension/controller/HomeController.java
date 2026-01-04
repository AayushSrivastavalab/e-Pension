package com.pension.controller;

import com.pension.entity.Deduction;
import com.pension.entity.Family;
import com.pension.entity.User;
import com.pension.entity.UserInfo;
import com.pension.repository.UserDetailsRepo;
import com.pension.service.DeductionService;
import com.pension.service.UserInfoService;
import com.pension.service.UserService;
import jakarta.servlet.http.HttpSession;
import jdk.jfr.Frequency;
import org.hibernate.usertype.LoggableUserType;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.w3c.dom.ls.LSException;

import java.util.*;


@Controller
public class HomeController {
    @Autowired
    private UserService userService;
    @Autowired
    UserInfoService userInfoService;

    @GetMapping("/")
    public String showlogin() {
        return "login";
    }
//    @GetMapping("/register")
//    public String ShowRegistrationForm() {
//        return "register";
//    }

    @GetMapping("/home")
    public String home1() {
        return "login";
    }
    @PostMapping("/register")
    public String captureuserdata(@ModelAttribute User user, Model model) {
        System.out.println("User information:" + user);
        int i = userService.saveUser(user);
        if (i > 0) {
//           Your account has been created successfully.
            model.addAttribute("msg", "DATA SAVED SACCESSFULLY");
        } else {
            model.addAttribute("msg", "DATA NOT SAVED");
        }

        return "register-success";
    }


    @PostMapping("/login")
    public String handleLogin(@RequestParam String email,
                              @RequestParam String psw,
                              Model model,
                              HttpSession session) {

        if (email == null || email.isBlank() || psw == null || psw.isBlank()) {
            model.addAttribute("loginError", "Email and password are required.");
            return "login";
        }

        boolean validUser = userService.loginUser(email, psw);
        if (!validUser) {
            model.addAttribute("loginError", "Invalid email or password.");
            return "login";
        }

        User user = userService.getUserByEmail(email);
        session.setAttribute("userName", user.getFullname());
        session.setAttribute("userEmail", user.getEmail());
        session.setAttribute("logged", "1");
        return "dashboard"; // redirect after successful login
    }

    @GetMapping("/contact")
    public String showContactForm() {
        return "contact-us";
    }

        @PostMapping("/contact")
    public String submitConatctForm(@RequestParam String name,
                                    @RequestParam String email,
                                    @RequestParam String subject,
                                    @RequestParam String message,
                                    Model model) {
        model.addAttribute("successMessage", "Thankyou," + name + ". Your Message has been sent.");


        return "contact-us";
    }


    @GetMapping("/information")
    public String showInformationForm() {
        return "Pension-manegment";
    }

    @GetMapping("/returnHome")
    public String returnHome() {
        return "Pension-manegment";
    }


    @GetMapping("/index")
    public String hello(Model model) {

        model.addAttribute("nameTest","Aayush");

        List<Map<String,String>> li = new ArrayList<>();
        Map<String,String> map = new HashMap();
        map.put("Name","Aayush");
        map.put("age","30");
        map.put("mobile","737901160");
        map.put("email","avi@gmail.com");
        li.add(map);
        model.addAttribute("userDetailsLitts",li);
        return "index" ;
    }
    @GetMapping("/dashboard")
    public String dashboard(){
        return "dashboard";
    }



    @GetMapping("/profile1")
    public String showProfile(Model model, HttpSession session) {

        User users=userService.getUserByEmail(session.getAttribute("userEmail").toString());
        System.out.println("user from dab : "+users);
        model.addAttribute("user",users);
        return "profile";


    }


    @GetMapping("/search")
    public String showSearch()
    {return "search";}

//    @PostMapping("/getPersonalDetails")
//    public String getPersonalDetails(Model model , @RequestParam String empId) {
//        System.out.println("employee id form UI : "+empId);
//        model.addAttribute("persoanl",userInfoService.getPersonalDetail(empId));
//        return "profile";
//    }
@PostMapping("/getPersonalDetails")
public String getPersonalDetails(Model model , @RequestParam String empId) {
    System.out.println("employee id form UI : "+empId);

    model.addAttribute("personal",userInfoService.getPersonalDetail(empId));
    model.addAttribute("deduction",userInfoService.getDeducationDetail(empId));
   List<Family> families= userInfoService.getfamilyDetails(empId);

    model.addAttribute("families",userInfoService.getfamilyDetails(empId));
    return "profile";
}
}

