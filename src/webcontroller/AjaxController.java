package webcontroller;

import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.*;
import org.springframework.web.bind.annotation.*;

import com.google.gson.Gson; // json package 
import beans.Contacts;
import dao.ContactsDao;


@Controller
@RequestMapping("ajax")
public class AjaxController {
@Autowired  
ContactsDao contactsdao;  //will inject contactsdao from xml file  
	
	
	
@RequestMapping(value ="demo1",method = RequestMethod.GET )
@ResponseBody
public String ajxcall(){
	
	 List<Contacts> list= contactsdao.getContacts(); 
	 String json = new Gson().toJson(list);
	return json;
}

@RequestMapping(value ="demo2/{fillname}",method = RequestMethod.GET )
@ResponseBody
public String ajxcallwithparam(@PathVariable("fillname") String fillname){
	
	return "2nd ajax call name:"+fillname;
}



@RequestMapping(value ="autoval",method = RequestMethod.GET )
@ResponseBody
public String ajaxcallautoval(){
	
	 List<Contacts> list= contactsdao.getContacts(); 
	 String json = new Gson().toJson(list);
	return json;
}


@RequestMapping(value ="searchcontact/{cid}",method = RequestMethod.GET )
@ResponseBody
public String searchforcontact(@PathVariable("cid") Integer cid){
	
	   Contacts contact=contactsdao.getContactById(cid); 
	
	   String json = new Gson().toJson(contact);
		return json;
	
	//return "2nd ajax call name:"+cid;
}









//String[] s= {"aa|aaa","bb|bb","cc|ccc","dd|ddd"};
//Convert the object to a JSON string
//String json1 = new Gson().toJson(s);

//Now convert the JSON string back to your java object
/* Type type = new TypeToken<List<DataObject>>(){}.getType();
List<DataObject> inpList = new Gson().fromJson(json, type);
for (int i=0;i<inpList.size();i++) {
  DataObject x = inpList.get(i);
  System.out.println(x);
}*/


	
}
