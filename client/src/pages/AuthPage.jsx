import { useState } from 'react';
import { api, session } from '../api.js';
import Message from '../components/Message.jsx';

export default function AuthPage({ onLogin, notice }) {
  const [isRegister, setIsRegister] = useState(false);
  const [showPassword, setShowPassword] = useState(false);
  const [form, setForm] = useState({ full_name: '', email: '', password: '' });
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(false);
  const change = (e) => setForm({ ...form, [e.target.name]: e.target.value });

  async function submit(event) {
    event.preventDefault();
    setBusy(true);
    setError('');
    try {
      const { token } = await api(isRegister ? '/auth/register' : '/auth/login', { method: 'POST', body: form });
      session.save(token);
      await onLogin();
    } catch (e) {
      setError(e.message);
    }
    setBusy(false);
  }

  function switchMode() {
    setIsRegister(!isRegister);
    setError('');
  }

  return (
    <main className="auth-wrap">
      <div className="auth-card">
        <header className="auth-head">
          <h1>SkillSwap</h1>
          <p>Swap skills with classmates at CTU Danao Campus</p>
        </header>

        <form className="auth-body" onSubmit={submit}>
          <h2>{isRegister ? 'Create account' : 'Log in'}</h2>

          {isRegister && (
            <label>Full name
              <input name="full_name" value={form.full_name} onChange={change} maxLength={100} required />
            </label>
          )}

          <label>Email
            <input type="email" name="email" value={form.email} onChange={change} maxLength={150} required />
          </label>

          <label>Password
            <input type={showPassword ? 'text' : 'password'} name="password" value={form.password}
              onChange={change} minLength={isRegister ? 8 : 1} maxLength={72} required />
          </label>

          <label className="check">
            <input type="checkbox" checked={showPassword} onChange={(e) => setShowPassword(e.target.checked)} />
            Show password
          </label>

          <Message error={error || notice} />

          <button className="auth-submit" disabled={busy}>
            {isRegister ? 'Create account' : 'Log in'}
          </button>

          <p className="auth-switch">
            {isRegister ? 'Already have an account?' : 'New to SkillSwap?'}
            <button type="button" className="link" onClick={switchMode}>
              {isRegister ? 'Log in' : 'Create an account'}
            </button>
          </p>
        </form>
      </div>
    </main>
  );
}