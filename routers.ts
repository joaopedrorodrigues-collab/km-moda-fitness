import { COOKIE_NAME } from "@shared/const";
import { getSessionCookieOptions } from "./_core/cookies";
import { systemRouter } from "./_core/systemRouter";
import { publicProcedure, router } from "./_core/trpc";
import { z } from "zod";
import { 
  getAllProducts,
  getLowStockProducts,
  getAllCategories,
  getAllOrders,
  getOrdersByCustomerId,
  getDashboardStats,
  getAllCustomers,
} from "./db";

export const appRouter = router({
  system: systemRouter,
  auth: router({
    me: publicProcedure.query((opts) => opts.ctx.user),
    logout: publicProcedure.mutation(({ ctx }) => {
      const cookieOptions = getSessionCookieOptions(ctx.req);
      ctx.res.clearCookie(COOKIE_NAME, { ...cookieOptions, maxAge: -1 });
      return {
        success: true,
      } as const;
    }),
  }),

  // ============================================================
  // PRODUCTS ROUTER
  // ============================================================
  products: router({
    list: publicProcedure.query(async () => {
      return await getAllProducts();
    }),

    lowStock: publicProcedure.query(async () => {
      return await getLowStockProducts();
    }),
  }),

  // ============================================================
  // CATEGORIES ROUTER
  // ============================================================
  categories: router({
    list: publicProcedure.query(async () => {
      return await getAllCategories();
    }),
  }),

  // ============================================================
  // CUSTOMERS ROUTER
  // ============================================================
  customers: router({
    list: publicProcedure.query(async () => {
      return await getAllCustomers();
    }),
  }),

  // ============================================================
  // ORDERS ROUTER
  // ============================================================
  orders: router({
    list: publicProcedure.query(async () => {
      return await getAllOrders();
    }),

    byCustomer: publicProcedure
      .input(z.object({ customerId: z.number() }))
      .query(async ({ input }) => {
        return await getOrdersByCustomerId(input.customerId);
      }),
  }),

  // ============================================================
  // ANALYTICS ROUTER
  // ============================================================
  analytics: router({
    dashboard: publicProcedure.query(async () => {
      return await getDashboardStats();
    }),
  }),
});

export type AppRouter = typeof appRouter;
