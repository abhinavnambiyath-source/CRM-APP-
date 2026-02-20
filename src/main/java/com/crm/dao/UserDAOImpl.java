package com.crm.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.crm.dto.User;
import com.crm.util.DBConn;

public class UserDAOImpl implements UserDAO{
    Connection con=null;
	 @Override
	 public boolean registerUser(User user) {
	  con=DBConn.getConnection();
	//  String register="INSERT INTO user VALUES("+user.getUserId()+",'"+user.getUserName()+"','"+user.getEmail()+"','"+user.getPassword()+"','"+user.getRole()+"')";
	  String register="INSERT INTO user VALUES(?,?,?,?,?)";
	  
	  try {
		   PreparedStatement pstmt=con.prepareStatement(register);
		   pstmt.setInt(1, user.getUserId());
		   pstmt.setString(2, user.getUserName());
		   pstmt.setString(3, user.getEmail());
		   pstmt.setString(4, user.getPassword());
		   pstmt.setString(5, user.getRole());
		   int count=pstmt.executeUpdate();
	   if(count>0) {
	    return true;
	   }
	  } catch (SQLException e) {
	   // TODO Auto-generated catch block
	   e.printStackTrace();
	  }
	  
	  return false;
	 }
	 @Override
	 public User loginUser(String email, String password) {
		 con=DBConn.getConnection();
		  String login="select * from user where email=? and password=?";
		  User user=null;
		  try {
		   PreparedStatement pstmt=con.prepareStatement(login);
		   pstmt.setString(1, email);
		   pstmt.setString(2, password);
		   ResultSet rs=pstmt.executeQuery();
		   if(rs.next()) {
		    user=new User();
		    user.setUserId(rs.getInt(1));
		    user.setUserName(rs.getString(2));
		    user.setEmail(rs.getString(3));
		    user.setPassword(rs.getString(4));
		    user.setRole(rs.getString(5));
		    return user;
		   }
		  } catch (SQLException e) {
		   // TODO Auto-generated catch block
		   e.printStackTrace();
		  }
		  return null;
		 }
	 
	  
	 @Override
	 public List<User> getAllUsers() {
		 con=DBConn.getConnection();
		 String allusers="select *from user";
		 List<User>ulist= new ArrayList();
		 
		 try {
			PreparedStatement pstmt=con.prepareStatement(allusers);
			ResultSet rs=pstmt.executeQuery();
			
			while(rs.next()) {
				User user= new User();
				user.setUserId(rs.getInt(1));
				user.setUserName(rs.getString(2));
				user.setEmail(rs.getString(3));
				user.setRole(rs.getString(5));
				ulist.add(user);//add new user into collection
				
			}
			return ulist;
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		 
		// TODO Auto-generated method stub
		return null;
	 }
	 @Override
	 public User getUserById(int uid) {
		 con=DBConn.getConnection();
		  String getUser="select * from user where uid=?";
		  User user=null;
		  try {
		   PreparedStatement pstmt=con.prepareStatement(getUser);
		   pstmt.setInt(1, uid);
		   
		   ResultSet rs=pstmt.executeQuery();
		   if(rs.next()) {
		    user=new User();
		    user.setUserId(rs.getInt(1));
		    user.setUserName(rs.getString(2));
		    user.setEmail(rs.getString(3));
		    user.setPassword(rs.getString(4));
		    user.setRole(rs.getString(5));
		    return user;
		   }
		  } catch (SQLException e) {
		   // TODO Auto-generated catch block
		   e.printStackTrace();
		  }
		  return null;
		 }
	 	@Override
	 	public boolean updateUser(User user) {
	 		con=DBConn.getConnection();
	 		String update="Update user SET Uname=?,email=?,password=?,role=? where uid=?";
	 		try {
				PreparedStatement pstmt=con.prepareStatement(update);
				pstmt.setString(1, user.getUserName());
				pstmt.setString(2, user.getEmail());
				pstmt.setString(3, user.getPassword());
				pstmt.setString(4, user.getRole());
				pstmt.setInt(5, user.getUserId());
				int count=pstmt.executeUpdate();
				return count>0;
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			return false;
	 		
	 	}
		@Override
		public boolean deleteUserById(int userId) {
			con=DBConn.getConnection();
			String delete="DELETE FROM user WHERE uid=?";
			try {
				PreparedStatement pstmt=con.prepareStatement(delete);
				pstmt.setInt(1, userId);
				int count=pstmt.executeUpdate();
				if(count>0) {
					return true;
				}
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
			// TODO Auto-generated method stub
			return false;
		}
	 	
}