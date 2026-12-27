import type { Request, Response, NextFunction } from 'express';
import jwt from 'jsonwebtoken';
export interface AuthRequest extends Request { adminId?: string }
export function requireAdmin(req: AuthRequest,res: Response,next: NextFunction){
 const token=req.cookies?.barbearia_session; if(!token) return res.status(401).json({error:'Autenticação necessária.'});
 try { const payload=jwt.verify(token,process.env.JWT_SECRET!) as {sub:string}; req.adminId=payload.sub; next(); } catch { return res.status(401).json({error:'Sessão inválida ou expirada.'}); }
}
