package webcontroller;
import java.nio.channels.SeekableByteChannel;
import java.util.Map;
import java.util.ArrayList;  
import java.util.List;  

//import org.apache.catalina.connector.Request;
import org.springframework.http.HttpRequest;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.ui.ModelMap;
import org.springframework.beans.factory.annotation.Autowired;  
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.ModelAttribute;

import java.text.SimpleDateFormat;
import java.util.Date;

import javax.swing.text.StyledEditorKit.BoldAction;

import org.springframework.beans.propertyeditors.CustomDateEditor;

import beans.Contacts;
import dao.ContactsDao;


@Controller
public class ContactsController {
	@Autowired  
	ContactsDao contactsdao;  //will inject contactsdao from xml file  
	
	@InitBinder
	public void initBinder(WebDataBinder binder) {
		SimpleDateFormat dateFormat = new SimpleDateFormat("dd MMM yyyy");
		binder.registerCustomEditor(Date.class, "dateofb", new CustomDateEditor(dateFormat, false));
	}
	
	
	
	@RequestMapping("/contactsadd")
	public ModelAndView addContacts() {
    
		ModelAndView model = new ModelAndView("ContactsForm");
		

		return model;
	}
	
	
	
	
	@RequestMapping(value="/savecontacts",method = RequestMethod.POST)
	public ModelAndView save(@ModelAttribute("contacts") Contacts contacts,BindingResult result){
		
		 if (result.hasErrors()) {

				ModelAndView model1 = new ModelAndView("ContactsForm");
				return model1;
		 }	
	contactsdao.save(contacts);
	
		
		return new ModelAndView("redirect:/viewcontactlist");//will redirect to viewemp request mapping
	}
	
	
	
	  @RequestMapping("/viewcontactlist")  
	    public ModelAndView viewcontacts(){  
	        List<Contacts> list= contactsdao.getContacts();  
	        return new ModelAndView("viewallcontacts","list",list);  
	    }  	
	
	
	  @RequestMapping(value="/editcontact/{id}")  
	    public ModelAndView edit(@PathVariable int id){  
	        Contacts contact=contactsdao.getContactById(id);  
	        
	        return new ModelAndView("contacteditform","contactobj",contact);  
	    }  
	  
	
	  @RequestMapping(value="/updatecontact",method = RequestMethod.POST)  
	    public ModelAndView editsave(@ModelAttribute("contacts") Contacts contacts){   
		contactsdao.update(contacts);  
	        return new ModelAndView("redirect:/viewcontactlist");  
	    }  
	  
	  
	  @RequestMapping(value="/viewcontact/{id}")  
	    public ModelAndView viewcontact(@PathVariable int id){  
	        Contacts contact=contactsdao.getContactById(id);  
	        
	        return new ModelAndView("viewcontact","contactobj",contact);  
	    }  
	  
	  @RequestMapping("/searchcontact")  
	    public ModelAndView searchviewcontacts(){  
	      
	        return new ModelAndView("SearchContact");  
	    } 
	  
	  
	  @RequestMapping(value="/deletecontact/{id}",method = RequestMethod.GET)  
	    public ModelAndView deletecontact(@PathVariable int id){  
		  contactsdao.delete(id);  
	        return new ModelAndView("redirect:/viewcontactlist");  
	    }  
	  
	  
	  
	  
	  
	  
	  
	  
	  
	  
	  
	  
	  
	  
	  
}
