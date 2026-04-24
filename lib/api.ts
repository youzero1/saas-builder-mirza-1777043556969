import type { User, CreateUserPayload, UpdateUserPayload } from '@/types';

const BASE = '/api/users';

async function handleResponse<T>(res: Response): Promise<T> {
  if (!res.ok) {
    const body = await res.json().catch(() => ({}));
    throw new Error(body?.error ? JSON.stringify(body.error) : `HTTP ${res.status}`);
  }
  return res.json() as Promise<T>;
}

export async function fetchUsers(): Promise<User[]> {
  const res = await fetch(BASE);
  return handleResponse<User[]>(res);
}

export async function fetchUser(id: string): Promise<User> {
  const res = await fetch(`${BASE}/${id}`);
  return handleResponse<User>(res);
}

export async function createUser(payload: CreateUserPayload): Promise<User> {
  const res = await fetch(BASE, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(payload),
  });
  return handleResponse<User>(res);
}

export async function updateUser(id: string, payload: UpdateUserPayload): Promise<User> {
  const res = await fetch(`${BASE}/${id}`, {
    method: 'PUT',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(payload),
  });
  return handleResponse<User>(res);
}

export async function deleteUser(id: string): Promise<{ success: boolean }> {
  const res = await fetch(`${BASE}/${id}`, { method: 'DELETE' });
  return handleResponse<{ success: boolean }>(res);
}
