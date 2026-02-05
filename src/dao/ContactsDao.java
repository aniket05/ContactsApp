package dao;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.sql.ResultSet;  
import java.sql.SQLException;  
import java.util.List;  
import org.springframework.jdbc.core.BeanPropertyRowMapper;  
import org.springframework.jdbc.core.JdbcTemplate;  
import org.springframework.jdbc.core.RowMapper;  
import beans.Contacts; 
public class ContactsDao {

	    JdbcTemplate template;  
		  
		public void setTemplate(JdbcTemplate template) {  
		    this.template = template;  
		}  
		
		public int save(Contacts p){  
		    String sql="insert into contacts(`cname`, `dateofbirth`, `email_id`, `phone`, `address`)"
		    		+ "values('"+p.getCname()+"','"+this.mysqldateformat(p.getDateofb())+"','"+p.getEmailid()+"','"+p.getPhone()+"','"+p.getAddres()+"')";  
		    return template.update(sql);  
		}  

	public String mysqldateformat(Date d){
		
		 String pattern = "yyyy-MM-dd";
	        SimpleDateFormat formatter = new SimpleDateFormat(pattern);
	        String mysqlDateString = formatter.format(d);
		
		
		  return mysqlDateString;
	}
	
	
	public List<Contacts> getContacts(){  
	    return template.query("select * from contacts",new RowMapper<Contacts>(){  
	        public Contacts mapRow(ResultSet rs, int row) throws SQLException {  
	        	Contacts c=new Contacts();  
	            c.setCid(rs.getInt(1));  
	            c.setCname(rs.getString(2));  
	            c.setDateofb(rs.getDate(3));
	            c.setEmailid(rs.getString(4));  
	            c.setPhone(rs.getLong(5));
	            c.setAddres(rs.getString(6));
	            return c;  
	        }  
	    });  
	}  
	
	
	public Contacts getContactById(int cid){  
	    String sql="select cid as cid,cname as cname,dateofbirth as dateofb,email_id as emailid,phone as phone,address as addres from contacts where cid=?";  
	    return template.queryForObject(sql, new Object[]{cid},new BeanPropertyRowMapper<Contacts>(Contacts.class));  
	}  
	
	
	public int update(Contacts c){  
	    String sql="update contacts set cname='"+c.getCname()+"', dateofbirth='"+this.mysqldateformat(c.getDateofb())+"',email_id='"+c.getEmailid()+"',phone='"+c.getPhone()+"',address='"+c.getAddres()+"'  where cid='"+c.getCid()+"'";  
	    return template.update(sql);  
	}  
	
	
	public int delete(int id){  
	    String sql="delete from contacts where cid="+id+"";  
	    return template.update(sql);  
	}  
	
	
}
