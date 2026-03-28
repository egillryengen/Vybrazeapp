// src/tmp/import-test.ts
import { UserBasic } from '../features/user/models/userBasic';

const u: UserBasic = { id: 'test', displayName: 'Egil' };
console.log(u.displayName);
