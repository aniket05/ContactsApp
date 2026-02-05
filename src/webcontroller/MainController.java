package webcontroller;

import java.nio.channels.SeekableByteChannel;
import java.util.Map;
//import org.apache.catalina.connector.Request;
import org.springframework.http.HttpRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.beans.factory.annotation.Autowired;  
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.servlet.ModelAndView;
import beans.User;  
import dao.UserDao;  
@Controller
@SessionAttributes("username")
public class MainController {
@Autowired  
 UserDao userdao;//will inject userdao from xml file  
	
	
	@RequestMapping("/")
	public ModelAndView login() {

		ModelAndView model = new ModelAndView("Login");
		model.addObject("errormessage","");

		return model;
	}
	
	
	@RequestMapping(value = "/logindo", method = RequestMethod.POST)
	public ModelAndView main(@RequestParam Map<String,String> reqPar) {

		String uname = reqPar.get("uname");
		String password = reqPar.get("password");	
		
		User u = userdao.getUserforValid(uname,password);
		if(!(u == null)){
		         //System.out.println(u.getUsername());
		        //System.out.println(u.getPassword());
	
		ModelAndView model = new ModelAndView("redirect:/mainmenu");
		//mod.put("username", uname);
		model.addObject("username",uname);
		return model;
			
		} else{
			//System.out.println(uname+"---"+password);
			ModelAndView model = new ModelAndView("Login");
			model.addObject("errormessage","* User name or password is wrong ");
			return model;
	}
	
		
	}

	
	@RequestMapping(value = "/mainmenu") 
	public ModelAndView mainmenu() {
		
		ModelAndView model = new ModelAndView("Main");

		return model;
	
	}
	
	
	@RequestMapping("/logout")
	public ModelAndView logout(SessionStatus status) {
		//session.invalidate();
		  status.setComplete();
		ModelAndView model = new ModelAndView("redirect:/");
	
		return model;
		
	}
	
	//@RequestMapping("/submitAdmissionForm.html")
	//public ModelAndView submitAdmissionForm(@RequestParam("studentName") String name, @RequestParam("studentHobby") String hobby) {

//		ModelAndView model = new ModelAndView("AdmissionSuccess");
//		model.addObject("msg","Details submitted by you:: Name: "+name+ ", Hobby: " + hobby);

//		return model;
//	}
	
}