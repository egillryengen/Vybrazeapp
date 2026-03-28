// File: userBasic.ts
// src/features/user/models/userBasic.ts
export interface UserBasic {
  id: string;
  displayName?: string;
  firstName?: string;
  lastName?: string;
  username?: string;
  avatarUrl?: string;
  city?: string;
  country?: string;
  language?: string;
  birthDate?: string; // ISO 8601 string, e.g. "1990-05-20"
  gender?: 'male' | 'female' | 'other' | 'unspecified';
  verified?: boolean;
  trustScore?: number; // 0-100
  bio?: string;
  interests?: string[]; // tags or categories
  createdAt?: string; // ISO
  updatedAt?: string; // ISO

  // Internal / technical fields (do not render in UI)
  internalFlags?: Record<string, any>;
  deviceIds?: string[]; // internal
  lastLoginIp?: string; // internal
}
