package com.asiphe.persistence;

import com.asiphe.model.admin;

public interface AdminRepository {

	admin login(String username, String password);
}
