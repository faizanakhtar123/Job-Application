package com.faizan.jobapp.controller;

import com.faizan.jobapp.model.JobPost;
import com.faizan.jobapp.repo.JobRepo;
import com.faizan.jobapp.service.JobService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class JobController {
    private final JobService jobService;
    public JobController(JobService jobService){
        this.jobService = jobService;
    }
      @GetMapping({"/" , "/home"})
      public String home(){
          return "home";
      }
      @GetMapping("/addjob")
      public String addJob() {
          return "addjob";
      }
      @PostMapping("/handleForm")
      public String handleForm(@ModelAttribute JobPost jobPost){
          jobService.addJob(jobPost);
          return "redirect:/viewalljobs";
      }

      @GetMapping("/viewalljobs")
      public String viewAllJobs(Model model){
          model.addAttribute("jobPosts", jobService.getAllJobs());
          return "viewalljob";
      }
      @GetMapping("/job/{postId}")
      public String getJob(@PathVariable int postId, Model model){
          JobPost jobPost = jobService.getJobById(postId);
          model.addAttribute("jobPost",jobPost);
          return "success";
      }
}
