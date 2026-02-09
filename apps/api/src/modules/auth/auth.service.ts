import { Injectable } from '@nestjs/common';

@Injectable()
export class AuthService {
  register(email: string, password: string) {
    return { email, status: 'registered' };
  }

  login(email: string, password: string) {
    return { email, status: 'logged_in' };
  }
}
