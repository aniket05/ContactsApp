package dao;

import java.sql.ResultSet;  
import java.sql.SQLException;  
import java.util.List;  
import org.springframework.jdbc.core.BeanPropertyRowMapper;  
import org.springframework.jdbc.core.JdbcTemplate;  
import org.springframework.jdbc.core.RowMapper;  
import beans.User;  

public class UserDao {

	JdbcTemplate template;  
	  
	public void setTemplate(JdbcTemplate template) {  
	    this.template = template;  
	}  
	
	
	
	public User getUserforValid(String username,String password){  
		try{
	    String sql="select * from User where username=? and password=? limit 1";  
	    return template.queryForObject(sql, new Object[]{username,password},new BeanPropertyRowMapper<User>(User.class));  
		}catch(Exception ex){
			
			return null;
		}	
		
		}  	
	
	
}
