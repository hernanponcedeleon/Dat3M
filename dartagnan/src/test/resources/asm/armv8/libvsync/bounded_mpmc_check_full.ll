; ModuleID = '/opt/libvsync/test/queue/bounded_mpmc_check_full.c'
source_filename = "/opt/libvsync/test/queue/bounded_mpmc_check_full.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.bounded_mpmc_s = type { %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, ptr, i32 }
%struct.vatomic32_s = type { i32 }
%struct.xbo_s = type { i32, i32, i32, i32 }
%struct.run_info_t = type { i64, i64, i8, ptr }
%struct.cpu_set_t = type { [16 x i64] }

@g_val = dso_local global [9000 x i64] zeroinitializer, align 8, !dbg !0
@g_queue = dso_local global %struct.bounded_mpmc_s zeroinitializer, align 8, !dbg !85
@g_buf = dso_local global [9000 x ptr] zeroinitializer, align 8, !dbg !80
@.str = private unnamed_addr constant [24 x i8] c"ret == QUEUE_BOUNDED_OK\00", align 1, !dbg !50
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/queue/bounded_mpmc_check_full.c\00", align 1, !dbg !57
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !62
@.str.2 = private unnamed_addr constant [22 x i8] c"(dequeued % 10U) == 1\00", align 1, !dbg !68
@.str.3 = private unnamed_addr constant [26 x i8] c"dequeued <= (6 * 10U + 1)\00", align 1, !dbg !73
@.str.4 = private unnamed_addr constant [26 x i8] c"ret == QUEUE_BOUNDED_FULL\00", align 1, !dbg !78
@.str.5 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1, !dbg !103
@.str.6 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1, !dbg !106
@.str.7 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_mpmc.h\00", align 1, !dbg !108
@__PRETTY_FUNCTION__.bounded_mpmc_init = private unnamed_addr constant [61 x i8] c"void bounded_mpmc_init(bounded_mpmc_t *, void **, vuint32_t)\00", align 1, !dbg !113
@.str.8 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1, !dbg !118
@.str.9 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1, !dbg !123
@g_go = internal global %struct.vatomic32_s zeroinitializer, align 4, !dbg !141
@.str.10 = private unnamed_addr constant [30 x i8] c"0 && \22failed to set affinity\22\00", align 1, !dbg !128
@.str.11 = private unnamed_addr constant [50 x i8] c"/opt/libvsync/test/include/test/thread_launcher.h\00", align 1, !dbg !133
@__PRETTY_FUNCTION__.set_cpu_affinity = private unnamed_addr constant [31 x i8] c"void set_cpu_affinity(vsize_t)\00", align 1, !dbg !138

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @writer(ptr noundef %0) #0 !dbg !152 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !154, !DIExpression(), !155)
    #dbg_declare(ptr %3, !156, !DIExpression(), !157)
  %7 = load ptr, ptr %2, align 8, !dbg !158
  %8 = ptrtoint ptr %7 to i64, !dbg !159
  store i64 %8, ptr %3, align 8, !dbg !157
    #dbg_declare(ptr %4, !160, !DIExpression(), !169)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !170
    #dbg_declare(ptr %5, !171, !DIExpression(), !173)
  store i64 0, ptr %5, align 8, !dbg !173
  br label %9, !dbg !174

9:                                                ; preds = %31, %1
  %10 = load i64, ptr %5, align 8, !dbg !175
  %11 = icmp ult i64 %10, 1500, !dbg !177
  br i1 %11, label %12, label %34, !dbg !178

12:                                               ; preds = %9
    #dbg_declare(ptr %6, !179, !DIExpression(), !181)
  %13 = load i64, ptr %3, align 8, !dbg !182
  %14 = mul i64 %13, 1500, !dbg !183
  %15 = load i64, ptr %5, align 8, !dbg !184
  %16 = add i64 %14, %15, !dbg !185
  store i64 %16, ptr %6, align 8, !dbg !181
  %17 = load i64, ptr %3, align 8, !dbg !186
  %18 = mul i64 %17, 10, !dbg !187
  %19 = load i64, ptr %5, align 8, !dbg !188
  %20 = add i64 %18, %19, !dbg !189
  %21 = add i64 %20, 1, !dbg !190
  %22 = load i64, ptr %6, align 8, !dbg !191
  %23 = getelementptr inbounds [9000 x i64], ptr @g_val, i64 0, i64 %22, !dbg !192
  store i64 %21, ptr %23, align 8, !dbg !193
  br label %24, !dbg !194

24:                                               ; preds = %29, %12
  %25 = load i64, ptr %6, align 8, !dbg !195
  %26 = getelementptr inbounds [9000 x i64], ptr @g_val, i64 0, i64 %25, !dbg !196
  %27 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %26), !dbg !197
  %28 = icmp ne i32 %27, 0, !dbg !198
  br i1 %28, label %29, label %30, !dbg !194

29:                                               ; preds = %24
  call void @xbo_backoff(ptr noundef %4, ptr noundef @xbo_nop, ptr noundef @sched_yield), !dbg !199
  br label %24, !dbg !194, !llvm.loop !201

30:                                               ; preds = %24
  call void @xbo_reset(ptr noundef %4), !dbg !204
  br label %31, !dbg !205

31:                                               ; preds = %30
  %32 = load i64, ptr %5, align 8, !dbg !206
  %33 = add i64 %32, 1, !dbg !206
  store i64 %33, ptr %5, align 8, !dbg !206
  br label %9, !dbg !207, !llvm.loop !208

34:                                               ; preds = %9
  ret ptr null, !dbg !210
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @xbo_init(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 !dbg !211 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !215, !DIExpression(), !216)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !217, !DIExpression(), !218)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !219, !DIExpression(), !220)
  store i32 %3, ptr %8, align 4
    #dbg_declare(ptr %8, !221, !DIExpression(), !222)
  %9 = load i32, ptr %6, align 4, !dbg !223
  %10 = load ptr, ptr %5, align 8, !dbg !224
  %11 = getelementptr inbounds %struct.xbo_s, ptr %10, i32 0, i32 3, !dbg !225
  store i32 %9, ptr %11, align 4, !dbg !226
  %12 = load ptr, ptr %5, align 8, !dbg !227
  %13 = getelementptr inbounds %struct.xbo_s, ptr %12, i32 0, i32 0, !dbg !228
  store i32 %9, ptr %13, align 4, !dbg !229
  %14 = load i32, ptr %7, align 4, !dbg !230
  %15 = load ptr, ptr %5, align 8, !dbg !231
  %16 = getelementptr inbounds %struct.xbo_s, ptr %15, i32 0, i32 1, !dbg !232
  store i32 %14, ptr %16, align 4, !dbg !233
  %17 = load i32, ptr %8, align 4, !dbg !234
  %18 = load ptr, ptr %5, align 8, !dbg !235
  %19 = getelementptr inbounds %struct.xbo_s, ptr %18, i32 0, i32 2, !dbg !236
  store i32 %17, ptr %19, align 4, !dbg !237
  ret void, !dbg !238
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @bounded_mpmc_enq(ptr noundef %0, ptr noundef %1) #0 !dbg !239 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !244, !DIExpression(), !245)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !246, !DIExpression(), !247)
    #dbg_declare(ptr %6, !248, !DIExpression(), !249)
    #dbg_declare(ptr %7, !250, !DIExpression(), !251)
  %8 = load ptr, ptr %4, align 8, !dbg !252
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 0, !dbg !253
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !254
  store i32 %10, ptr %6, align 4, !dbg !255
  %11 = load i32, ptr %6, align 4, !dbg !256
  %12 = load ptr, ptr %4, align 8, !dbg !258
  %13 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %12, i32 0, i32 3, !dbg !259
  %14 = call i32 @vatomic32_read_rlx(ptr noundef %13), !dbg !260
  %15 = sub i32 %11, %14, !dbg !261
  %16 = load ptr, ptr %4, align 8, !dbg !262
  %17 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %16, i32 0, i32 5, !dbg !263
  %18 = load i32, ptr %17, align 8, !dbg !263
  %19 = icmp eq i32 %15, %18, !dbg !264
  br i1 %19, label %20, label %21, !dbg !265

20:                                               ; preds = %2
  store i32 1, ptr %3, align 4, !dbg !266
  br label %51, !dbg !266

21:                                               ; preds = %2
  %22 = load i32, ptr %6, align 4, !dbg !268
  %23 = add i32 %22, 1, !dbg !269
  store i32 %23, ptr %7, align 4, !dbg !270
  %24 = load ptr, ptr %4, align 8, !dbg !271
  %25 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %24, i32 0, i32 0, !dbg !273
  %26 = load i32, ptr %6, align 4, !dbg !274
  %27 = load i32, ptr %7, align 4, !dbg !275
  %28 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %25, i32 noundef %26, i32 noundef %27), !dbg !276
  %29 = load i32, ptr %6, align 4, !dbg !277
  %30 = icmp ne i32 %28, %29, !dbg !278
  br i1 %30, label %31, label %32, !dbg !279

31:                                               ; preds = %21
  store i32 3, ptr %3, align 4, !dbg !280
  br label %51, !dbg !280

32:                                               ; preds = %21
  %33 = load ptr, ptr %5, align 8, !dbg !282
  %34 = load ptr, ptr %4, align 8, !dbg !283
  %35 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %34, i32 0, i32 4, !dbg !284
  %36 = load ptr, ptr %35, align 8, !dbg !284
  %37 = load i32, ptr %6, align 4, !dbg !285
  %38 = load ptr, ptr %4, align 8, !dbg !286
  %39 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %38, i32 0, i32 5, !dbg !287
  %40 = load i32, ptr %39, align 8, !dbg !287
  %41 = urem i32 %37, %40, !dbg !288
  %42 = zext i32 %41 to i64, !dbg !283
  %43 = getelementptr inbounds ptr, ptr %36, i64 %42, !dbg !283
  store ptr %33, ptr %43, align 8, !dbg !289
  %44 = load ptr, ptr %4, align 8, !dbg !290
  %45 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %44, i32 0, i32 1, !dbg !291
  %46 = load i32, ptr %6, align 4, !dbg !292
  %47 = call i32 @vatomic32_await_eq_acq(ptr noundef %45, i32 noundef %46), !dbg !293
  %48 = load ptr, ptr %4, align 8, !dbg !294
  %49 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %48, i32 0, i32 1, !dbg !295
  %50 = load i32, ptr %7, align 4, !dbg !296
  call void @vatomic32_write_rel(ptr noundef %49, i32 noundef %50), !dbg !297
  store i32 0, ptr %3, align 4, !dbg !298
  br label %51, !dbg !298

51:                                               ; preds = %32, %31, %20
  %52 = load i32, ptr %3, align 4, !dbg !299
  ret i32 %52, !dbg !299
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @xbo_backoff(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !300 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !308, !DIExpression(), !309)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !310, !DIExpression(), !311)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !312, !DIExpression(), !313)
    #dbg_declare(ptr %7, !314, !DIExpression(), !316)
  store i32 0, ptr %7, align 4, !dbg !316
  br label %8, !dbg !317

8:                                                ; preds = %17, %3
  %9 = load i32, ptr %7, align 4, !dbg !318
  %10 = load ptr, ptr %4, align 8, !dbg !320
  %11 = getelementptr inbounds %struct.xbo_s, ptr %10, i32 0, i32 1, !dbg !321
  %12 = load i32, ptr %11, align 4, !dbg !321
  %13 = icmp ult i32 %9, %12, !dbg !322
  br i1 %13, label %14, label %20, !dbg !323

14:                                               ; preds = %8
  %15 = load ptr, ptr %5, align 8, !dbg !324
  %16 = call i32 %15(), !dbg !324
  br label %17, !dbg !326

17:                                               ; preds = %14
  %18 = load i32, ptr %7, align 4, !dbg !327
  %19 = add i32 %18, 1, !dbg !327
  store i32 %19, ptr %7, align 4, !dbg !327
  br label %8, !dbg !328, !llvm.loop !329

20:                                               ; preds = %8
  %21 = load ptr, ptr %4, align 8, !dbg !331
  %22 = getelementptr inbounds %struct.xbo_s, ptr %21, i32 0, i32 3, !dbg !332
  %23 = load i32, ptr %22, align 4, !dbg !332
  %24 = icmp eq i32 %23, 0, !dbg !333
  br i1 %24, label %25, label %26, !dbg !331

25:                                               ; preds = %20
  br label %34, !dbg !331

26:                                               ; preds = %20
  %27 = load ptr, ptr %4, align 8, !dbg !334
  %28 = getelementptr inbounds %struct.xbo_s, ptr %27, i32 0, i32 3, !dbg !335
  %29 = load i32, ptr %28, align 4, !dbg !335
  %30 = load ptr, ptr %4, align 8, !dbg !336
  %31 = getelementptr inbounds %struct.xbo_s, ptr %30, i32 0, i32 2, !dbg !337
  %32 = load i32, ptr %31, align 4, !dbg !337
  %33 = mul i32 %29, %32, !dbg !338
  br label %34, !dbg !331

34:                                               ; preds = %26, %25
  %35 = phi i32 [ 1, %25 ], [ %33, %26 ], !dbg !331
  %36 = load ptr, ptr %4, align 8, !dbg !339
  %37 = getelementptr inbounds %struct.xbo_s, ptr %36, i32 0, i32 3, !dbg !340
  store i32 %35, ptr %37, align 4, !dbg !341
  %38 = load ptr, ptr %4, align 8, !dbg !342
  %39 = getelementptr inbounds %struct.xbo_s, ptr %38, i32 0, i32 3, !dbg !344
  %40 = load i32, ptr %39, align 4, !dbg !344
  %41 = load ptr, ptr %4, align 8, !dbg !345
  %42 = getelementptr inbounds %struct.xbo_s, ptr %41, i32 0, i32 1, !dbg !346
  %43 = load i32, ptr %42, align 4, !dbg !346
  %44 = icmp ugt i32 %40, %43, !dbg !347
  br i1 %44, label %45, label %53, !dbg !348

45:                                               ; preds = %34
  %46 = load ptr, ptr %4, align 8, !dbg !349
  %47 = getelementptr inbounds %struct.xbo_s, ptr %46, i32 0, i32 1, !dbg !351
  %48 = load i32, ptr %47, align 4, !dbg !351
  %49 = load ptr, ptr %4, align 8, !dbg !352
  %50 = getelementptr inbounds %struct.xbo_s, ptr %49, i32 0, i32 3, !dbg !353
  store i32 %48, ptr %50, align 4, !dbg !354
  %51 = load ptr, ptr %6, align 8, !dbg !355
  %52 = call i32 %51(), !dbg !355
  br label %53, !dbg !356

53:                                               ; preds = %45, %34
  ret void, !dbg !357
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @xbo_nop() #0 !dbg !358 {
  %1 = alloca i32, align 4
    #dbg_declare(ptr %1, !359, !DIExpression(), !361)
  store volatile i32 0, ptr %1, align 4, !dbg !361
  %2 = load volatile i32, ptr %1, align 4, !dbg !362
  ret i32 %2, !dbg !363
}

; Function Attrs: nounwind
declare i32 @sched_yield() #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @xbo_reset(ptr noundef %0) #0 !dbg !364 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !367, !DIExpression(), !368)
  %3 = load ptr, ptr %2, align 8, !dbg !369
  %4 = getelementptr inbounds %struct.xbo_s, ptr %3, i32 0, i32 0, !dbg !370
  %5 = load i32, ptr %4, align 4, !dbg !370
  %6 = load ptr, ptr %2, align 8, !dbg !371
  %7 = getelementptr inbounds %struct.xbo_s, ptr %6, i32 0, i32 3, !dbg !372
  store i32 %5, ptr %7, align 4, !dbg !373
  ret void, !dbg !374
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !375 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !376, !DIExpression(), !377)
  store i32 0, ptr %2, align 4, !dbg !377
  call void @bounded_mpmc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 9000), !dbg !378
  call void @launch_threads(i64 noundef 6, ptr noundef @writer), !dbg !379
    #dbg_declare(ptr %3, !380, !DIExpression(), !381)
  store ptr null, ptr %3, align 8, !dbg !381
  %5 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %3), !dbg !382
  store i32 %5, ptr %2, align 4, !dbg !383
  %6 = load i32, ptr %2, align 4, !dbg !384
  %7 = icmp eq i32 %6, 0, !dbg !384
  br i1 %7, label %8, label %9, !dbg !387

8:                                                ; preds = %0
  br label %10, !dbg !387

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 74, ptr noundef @__PRETTY_FUNCTION__.main) #6, !dbg !384
  unreachable, !dbg !384

10:                                               ; preds = %8
    #dbg_declare(ptr %4, !388, !DIExpression(), !389)
  %11 = load ptr, ptr %3, align 8, !dbg !390
  %12 = load i64, ptr %11, align 8, !dbg !391
  store i64 %12, ptr %4, align 8, !dbg !389
  %13 = load i64, ptr %4, align 8, !dbg !392
  %14 = urem i64 %13, 10, !dbg !392
  %15 = icmp eq i64 %14, 1, !dbg !392
  br i1 %15, label %16, label %17, !dbg !395

16:                                               ; preds = %10
  br label %18, !dbg !395

17:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 79, ptr noundef @__PRETTY_FUNCTION__.main) #6, !dbg !392
  unreachable, !dbg !392

18:                                               ; preds = %16
  %19 = load i64, ptr %4, align 8, !dbg !396
  %20 = icmp ule i64 %19, 61, !dbg !396
  br i1 %20, label %21, label %22, !dbg !399

21:                                               ; preds = %18
  br label %23, !dbg !399

22:                                               ; preds = %18
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 80, ptr noundef @__PRETTY_FUNCTION__.main) #6, !dbg !396
  unreachable, !dbg !396

23:                                               ; preds = %21
  %24 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %3), !dbg !400
  store i32 %24, ptr %2, align 4, !dbg !401
  %25 = load i32, ptr %2, align 4, !dbg !402
  %26 = icmp eq i32 %25, 0, !dbg !402
  br i1 %26, label %27, label %28, !dbg !405

27:                                               ; preds = %23
  br label %29, !dbg !405

28:                                               ; preds = %23
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 84, ptr noundef @__PRETTY_FUNCTION__.main) #6, !dbg !402
  unreachable, !dbg !402

29:                                               ; preds = %27
  %30 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %3), !dbg !406
  store i32 %30, ptr %2, align 4, !dbg !407
  %31 = load i32, ptr %2, align 4, !dbg !408
  %32 = icmp eq i32 %31, 1, !dbg !408
  br i1 %32, label %33, label %34, !dbg !411

33:                                               ; preds = %29
  br label %35, !dbg !411

34:                                               ; preds = %29
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 88, ptr noundef @__PRETTY_FUNCTION__.main) #6, !dbg !408
  unreachable, !dbg !408

35:                                               ; preds = %33
  br label %36, !dbg !412

36:                                               ; preds = %35
  br label %37, !dbg !413

37:                                               ; preds = %36
  %38 = load i32, ptr %2, align 4, !dbg !415
  br label %39, !dbg !415

39:                                               ; preds = %37
  %40 = load i64, ptr %4, align 8, !dbg !417
  br label %41, !dbg !417

41:                                               ; preds = %39
  br label %42, !dbg !419

42:                                               ; preds = %41
  br label %43, !dbg !417

43:                                               ; preds = %42
  br label %44, !dbg !415

44:                                               ; preds = %43
  br label %45, !dbg !413

45:                                               ; preds = %44
  ret i32 0, !dbg !421
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @bounded_mpmc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !422 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !425, !DIExpression(), !426)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !427, !DIExpression(), !428)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !429, !DIExpression(), !430)
  %7 = load ptr, ptr %5, align 8, !dbg !431
  %8 = icmp ne ptr %7, null, !dbg !431
  br i1 %8, label %9, label %11, !dbg !431

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !434

10:                                               ; preds = %9
  br label %12, !dbg !434

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #6, !dbg !431
  unreachable, !dbg !431

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4, !dbg !435
  %14 = icmp ne i32 %13, 0, !dbg !435
  br i1 %14, label %15, label %17, !dbg !435

15:                                               ; preds = %12
  br i1 true, label %16, label %17, !dbg !438

16:                                               ; preds = %15
  br label %18, !dbg !438

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.7, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #6, !dbg !435
  unreachable, !dbg !435

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 8, !dbg !439
  %20 = load ptr, ptr %4, align 8, !dbg !440
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 4, !dbg !441
  store ptr %19, ptr %21, align 8, !dbg !442
  %22 = load i32, ptr %6, align 4, !dbg !443
  %23 = load ptr, ptr %4, align 8, !dbg !444
  %24 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %23, i32 0, i32 5, !dbg !445
  store i32 %22, ptr %24, align 8, !dbg !446
  %25 = load ptr, ptr %4, align 8, !dbg !447
  %26 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %25, i32 0, i32 2, !dbg !448
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !449
  %27 = load ptr, ptr %4, align 8, !dbg !450
  %28 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %27, i32 0, i32 3, !dbg !451
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !452
  %29 = load ptr, ptr %4, align 8, !dbg !453
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 0, !dbg !454
  call void @vatomic32_init(ptr noundef %30, i32 noundef 0), !dbg !455
  %31 = load ptr, ptr %4, align 8, !dbg !456
  %32 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %31, i32 0, i32 1, !dbg !457
  call void @vatomic32_init(ptr noundef %32, i32 noundef 0), !dbg !458
  ret void, !dbg !459
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @launch_threads(i64 noundef %0, ptr noundef %1) #0 !dbg !460 {
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i64 %0, ptr %3, align 8
    #dbg_declare(ptr %3, !463, !DIExpression(), !464)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !465, !DIExpression(), !466)
    #dbg_declare(ptr %5, !467, !DIExpression(), !468)
  %6 = load i64, ptr %3, align 8, !dbg !469
  %7 = mul i64 32, %6, !dbg !470
  %8 = call noalias ptr @malloc(i64 noundef %7) #7, !dbg !471
  store ptr %8, ptr %5, align 8, !dbg !468
  %9 = load ptr, ptr %5, align 8, !dbg !472
  %10 = load i64, ptr %3, align 8, !dbg !473
  %11 = load ptr, ptr %4, align 8, !dbg !474
  call void @create_threads(ptr noundef %9, i64 noundef %10, ptr noundef %11, i1 noundef true), !dbg !475
  %12 = load ptr, ptr %5, align 8, !dbg !476
  %13 = load i64, ptr %3, align 8, !dbg !477
  call void @await_threads(ptr noundef %12, i64 noundef %13), !dbg !478
  %14 = load ptr, ptr %5, align 8, !dbg !479
  call void @free(ptr noundef %14) #8, !dbg !480
  ret void, !dbg !481
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @bounded_mpmc_deq(ptr noundef %0, ptr noundef %1) #0 !dbg !482 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !485, !DIExpression(), !486)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !487, !DIExpression(), !488)
    #dbg_declare(ptr %6, !489, !DIExpression(), !490)
    #dbg_declare(ptr %7, !491, !DIExpression(), !492)
  %8 = load ptr, ptr %4, align 8, !dbg !493
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 2, !dbg !494
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !495
  store i32 %10, ptr %6, align 4, !dbg !496
  %11 = load i32, ptr %6, align 4, !dbg !497
  %12 = add i32 %11, 1, !dbg !498
  store i32 %12, ptr %7, align 4, !dbg !499
  %13 = load i32, ptr %6, align 4, !dbg !500
  %14 = load ptr, ptr %4, align 8, !dbg !502
  %15 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %14, i32 0, i32 1, !dbg !503
  %16 = call i32 @vatomic32_read_acq(ptr noundef %15), !dbg !504
  %17 = icmp eq i32 %13, %16, !dbg !505
  br i1 %17, label %18, label %19, !dbg !506

18:                                               ; preds = %2
  store i32 2, ptr %3, align 4, !dbg !507
  br label %48, !dbg !507

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 8, !dbg !509
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 2, !dbg !511
  %22 = load i32, ptr %6, align 4, !dbg !512
  %23 = load i32, ptr %7, align 4, !dbg !513
  %24 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %21, i32 noundef %22, i32 noundef %23), !dbg !514
  %25 = load i32, ptr %6, align 4, !dbg !515
  %26 = icmp ne i32 %24, %25, !dbg !516
  br i1 %26, label %27, label %28, !dbg !517

27:                                               ; preds = %19
  store i32 3, ptr %3, align 4, !dbg !518
  br label %48, !dbg !518

28:                                               ; preds = %19
  %29 = load ptr, ptr %4, align 8, !dbg !520
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 4, !dbg !521
  %31 = load ptr, ptr %30, align 8, !dbg !521
  %32 = load i32, ptr %6, align 4, !dbg !522
  %33 = load ptr, ptr %4, align 8, !dbg !523
  %34 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %33, i32 0, i32 5, !dbg !524
  %35 = load i32, ptr %34, align 8, !dbg !524
  %36 = urem i32 %32, %35, !dbg !525
  %37 = zext i32 %36 to i64, !dbg !520
  %38 = getelementptr inbounds ptr, ptr %31, i64 %37, !dbg !520
  %39 = load ptr, ptr %38, align 8, !dbg !520
  %40 = load ptr, ptr %5, align 8, !dbg !526
  store ptr %39, ptr %40, align 8, !dbg !527
  %41 = load ptr, ptr %4, align 8, !dbg !528
  %42 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %41, i32 0, i32 3, !dbg !529
  %43 = load i32, ptr %6, align 4, !dbg !530
  %44 = call i32 @vatomic32_await_eq_rlx(ptr noundef %42, i32 noundef %43), !dbg !531
  %45 = load ptr, ptr %4, align 8, !dbg !532
  %46 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %45, i32 0, i32 3, !dbg !533
  %47 = load i32, ptr %7, align 4, !dbg !534
  call void @vatomic32_write_rel(ptr noundef %46, i32 noundef %47), !dbg !535
  store i32 0, ptr %3, align 4, !dbg !536
  br label %48, !dbg !536

48:                                               ; preds = %28, %27, %18
  %49 = load i32, ptr %3, align 4, !dbg !537
  ret i32 %49, !dbg !537
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !538 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !544, !DIExpression(), !545)
    #dbg_declare(ptr %3, !546, !DIExpression(), !547)
  %4 = load ptr, ptr %2, align 8, !dbg !548
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !549
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #8, !dbg !550, !srcloc !551
  store i32 %6, ptr %3, align 4, !dbg !550
  %7 = load i32, ptr %3, align 4, !dbg !552
  ret i32 %7, !dbg !553
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !554 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !555, !DIExpression(), !556)
    #dbg_declare(ptr %3, !557, !DIExpression(), !558)
  %4 = load ptr, ptr %2, align 8, !dbg !559
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !560
  %6 = call i32 asm sideeffect "ldr ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #8, !dbg !561, !srcloc !562
  store i32 %6, ptr %3, align 4, !dbg !561
  %7 = load i32, ptr %3, align 4, !dbg !563
  ret i32 %7, !dbg !564
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_rel(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !565 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !570, !DIExpression(), !571)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !572, !DIExpression(), !573)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !574, !DIExpression(), !575)
    #dbg_declare(ptr %7, !576, !DIExpression(), !577)
    #dbg_declare(ptr %8, !578, !DIExpression(), !579)
  %9 = load i32, ptr %6, align 4, !dbg !580
  %10 = load i32, ptr %5, align 4, !dbg !581
  %11 = load ptr, ptr %4, align 8, !dbg !582
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !583
  %13 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:w}, $4\0Acmp ${0:w}, ${3:w}\0Ab.ne 2f\0Astlxr  ${1:w}, ${2:w}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #8, !dbg !584, !srcloc !585
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !584
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !584
  store i32 %14, ptr %7, align 4, !dbg !584
  store i32 %15, ptr %8, align 4, !dbg !584
  %16 = load i32, ptr %7, align 4, !dbg !586
  ret i32 %16, !dbg !587
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !588 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !591, !DIExpression(), !592)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !593, !DIExpression(), !594)
    #dbg_declare(ptr %5, !595, !DIExpression(), !596)
  %6 = load i32, ptr %4, align 4, !dbg !597
  %7 = load ptr, ptr %3, align 8, !dbg !598
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !599
  %9 = call i32 asm sideeffect "ldar ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.eq 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldaxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.ne 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #8, !dbg !600, !srcloc !601
  store i32 %9, ptr %5, align 4, !dbg !600
  %10 = load i32, ptr %5, align 4, !dbg !602
  ret i32 %10, !dbg !603
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !604 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !607, !DIExpression(), !608)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !609, !DIExpression(), !610)
  %5 = load i32, ptr %4, align 4, !dbg !611
  %6 = load ptr, ptr %3, align 8, !dbg !612
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !613
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #8, !dbg !614, !srcloc !615
  ret void, !dbg !616
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !617 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !619, !DIExpression(), !620)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !621, !DIExpression(), !622)
  %5 = load ptr, ptr %3, align 8, !dbg !623
  %6 = load i32, ptr %4, align 4, !dbg !624
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !625
  ret void, !dbg !626
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !627 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !628, !DIExpression(), !629)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !630, !DIExpression(), !631)
  %5 = load i32, ptr %4, align 4, !dbg !632
  %6 = load ptr, ptr %3, align 8, !dbg !633
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !634
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #8, !dbg !635, !srcloc !636
  ret void, !dbg !637
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @create_threads(ptr noundef %0, i64 noundef %1, ptr noundef %2, i1 noundef %3) #0 !dbg !638 {
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i8, align 1
  %9 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !641, !DIExpression(), !642)
  store i64 %1, ptr %6, align 8
    #dbg_declare(ptr %6, !643, !DIExpression(), !644)
  store ptr %2, ptr %7, align 8
    #dbg_declare(ptr %7, !645, !DIExpression(), !646)
  %10 = zext i1 %3 to i8
  store i8 %10, ptr %8, align 1
    #dbg_declare(ptr %8, !647, !DIExpression(), !648)
    #dbg_declare(ptr %9, !649, !DIExpression(), !650)
  store i64 0, ptr %9, align 8, !dbg !650
  store i64 0, ptr %9, align 8, !dbg !651
  br label %11, !dbg !653

11:                                               ; preds = %41, %4
  %12 = load i64, ptr %9, align 8, !dbg !654
  %13 = load i64, ptr %6, align 8, !dbg !656
  %14 = icmp ult i64 %12, %13, !dbg !657
  br i1 %14, label %15, label %44, !dbg !658

15:                                               ; preds = %11
  %16 = load i64, ptr %9, align 8, !dbg !659
  %17 = load ptr, ptr %5, align 8, !dbg !661
  %18 = load i64, ptr %9, align 8, !dbg !662
  %19 = getelementptr inbounds %struct.run_info_t, ptr %17, i64 %18, !dbg !661
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 1, !dbg !663
  store i64 %16, ptr %20, align 8, !dbg !664
  %21 = load ptr, ptr %7, align 8, !dbg !665
  %22 = load ptr, ptr %5, align 8, !dbg !666
  %23 = load i64, ptr %9, align 8, !dbg !667
  %24 = getelementptr inbounds %struct.run_info_t, ptr %22, i64 %23, !dbg !666
  %25 = getelementptr inbounds %struct.run_info_t, ptr %24, i32 0, i32 3, !dbg !668
  store ptr %21, ptr %25, align 8, !dbg !669
  %26 = load i8, ptr %8, align 1, !dbg !670
  %27 = trunc i8 %26 to i1, !dbg !670
  %28 = load ptr, ptr %5, align 8, !dbg !671
  %29 = load i64, ptr %9, align 8, !dbg !672
  %30 = getelementptr inbounds %struct.run_info_t, ptr %28, i64 %29, !dbg !671
  %31 = getelementptr inbounds %struct.run_info_t, ptr %30, i32 0, i32 2, !dbg !673
  %32 = zext i1 %27 to i8, !dbg !674
  store i8 %32, ptr %31, align 8, !dbg !674
  %33 = load ptr, ptr %5, align 8, !dbg !675
  %34 = load i64, ptr %9, align 8, !dbg !676
  %35 = getelementptr inbounds %struct.run_info_t, ptr %33, i64 %34, !dbg !675
  %36 = getelementptr inbounds %struct.run_info_t, ptr %35, i32 0, i32 0, !dbg !677
  %37 = load ptr, ptr %5, align 8, !dbg !678
  %38 = load i64, ptr %9, align 8, !dbg !679
  %39 = getelementptr inbounds %struct.run_info_t, ptr %37, i64 %38, !dbg !678
  %40 = call i32 @pthread_create(ptr noundef %36, ptr noundef null, ptr noundef @common_run, ptr noundef %39) #8, !dbg !680
  br label %41, !dbg !681

41:                                               ; preds = %15
  %42 = load i64, ptr %9, align 8, !dbg !682
  %43 = add i64 %42, 1, !dbg !682
  store i64 %43, ptr %9, align 8, !dbg !682
  br label %11, !dbg !683, !llvm.loop !684

44:                                               ; preds = %11
  call void @vatomic32_write(ptr noundef @g_go, i32 noundef 1), !dbg !686
  ret void, !dbg !687
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @await_threads(ptr noundef %0, i64 noundef %1) #0 !dbg !688 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !691, !DIExpression(), !692)
  store i64 %1, ptr %4, align 8
    #dbg_declare(ptr %4, !693, !DIExpression(), !694)
    #dbg_declare(ptr %5, !695, !DIExpression(), !696)
  store i64 0, ptr %5, align 8, !dbg !696
  store i64 0, ptr %5, align 8, !dbg !697
  br label %6, !dbg !699

6:                                                ; preds = %17, %2
  %7 = load i64, ptr %5, align 8, !dbg !700
  %8 = load i64, ptr %4, align 8, !dbg !702
  %9 = icmp ult i64 %7, %8, !dbg !703
  br i1 %9, label %10, label %20, !dbg !704

10:                                               ; preds = %6
  %11 = load ptr, ptr %3, align 8, !dbg !705
  %12 = load i64, ptr %5, align 8, !dbg !707
  %13 = getelementptr inbounds %struct.run_info_t, ptr %11, i64 %12, !dbg !705
  %14 = getelementptr inbounds %struct.run_info_t, ptr %13, i32 0, i32 0, !dbg !708
  %15 = load i64, ptr %14, align 8, !dbg !708
  %16 = call i32 @pthread_join(i64 noundef %15, ptr noundef null), !dbg !709
  br label %17, !dbg !710

17:                                               ; preds = %10
  %18 = load i64, ptr %5, align 8, !dbg !711
  %19 = add i64 %18, 1, !dbg !711
  store i64 %19, ptr %5, align 8, !dbg !711
  br label %6, !dbg !712, !llvm.loop !713

20:                                               ; preds = %6
  ret void, !dbg !715
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #1

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @common_run(ptr noundef %0) #0 !dbg !716 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !717, !DIExpression(), !718)
    #dbg_declare(ptr %3, !719, !DIExpression(), !720)
  %4 = load ptr, ptr %2, align 8, !dbg !721
  store ptr %4, ptr %3, align 8, !dbg !720
  %5 = load ptr, ptr %3, align 8, !dbg !722
  %6 = getelementptr inbounds %struct.run_info_t, ptr %5, i32 0, i32 2, !dbg !724
  %7 = load i8, ptr %6, align 8, !dbg !724
  %8 = trunc i8 %7 to i1, !dbg !724
  br i1 %8, label %9, label %13, !dbg !725

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8, !dbg !726
  %11 = getelementptr inbounds %struct.run_info_t, ptr %10, i32 0, i32 1, !dbg !727
  %12 = load i64, ptr %11, align 8, !dbg !727
  call void @set_cpu_affinity(i64 noundef %12), !dbg !728
  br label %13, !dbg !728

13:                                               ; preds = %9, %1
  br label %14, !dbg !729

14:                                               ; preds = %17, %13
  %15 = call i32 @vatomic32_read(ptr noundef @g_go), !dbg !729
  %16 = icmp eq i32 %15, 0, !dbg !729
  br i1 %16, label %17, label %18, !dbg !729

17:                                               ; preds = %14
  br label %14, !dbg !729, !llvm.loop !730

18:                                               ; preds = %14
  %19 = load ptr, ptr %3, align 8, !dbg !732
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 3, !dbg !733
  %21 = load ptr, ptr %20, align 8, !dbg !733
  %22 = load ptr, ptr %3, align 8, !dbg !734
  %23 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 0, i32 1, !dbg !735
  %24 = load i64, ptr %23, align 8, !dbg !735
  %25 = inttoptr i64 %24 to ptr, !dbg !736
  %26 = call ptr %21(ptr noundef %25), !dbg !732
  ret ptr %26, !dbg !737
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @set_cpu_affinity(i64 noundef %0) #0 !dbg !738 {
  %2 = alloca i64, align 8
  %3 = alloca i32, align 4
  %4 = alloca %struct.cpu_set_t, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
    #dbg_declare(ptr %2, !741, !DIExpression(), !742)
    #dbg_declare(ptr %3, !743, !DIExpression(), !744)
  %8 = call i32 @get_nprocs() #8, !dbg !745
  store i32 %8, ptr %3, align 4, !dbg !744
    #dbg_declare(ptr %4, !746, !DIExpression(), !754)
  br label %9, !dbg !755

9:                                                ; preds = %1
  call void @llvm.memset.p0.i64(ptr align 8 %4, i8 0, i64 128, i1 false), !dbg !755
  br label %10, !dbg !755

10:                                               ; preds = %9
    #dbg_declare(ptr %5, !756, !DIExpression(), !757)
  %11 = load i64, ptr %2, align 8, !dbg !758
  %12 = load i32, ptr %3, align 4, !dbg !759
  %13 = zext i32 %12 to i64, !dbg !760
  %14 = urem i64 %11, %13, !dbg !761
  store i64 %14, ptr %5, align 8, !dbg !757
    #dbg_declare(ptr %6, !762, !DIExpression(), !764)
  %15 = load i64, ptr %5, align 8, !dbg !764
  store i64 %15, ptr %6, align 8, !dbg !764
  %16 = load i64, ptr %6, align 8, !dbg !764
  %17 = udiv i64 %16, 8, !dbg !764
  %18 = icmp ult i64 %17, 128, !dbg !764
  br i1 %18, label %19, label %30, !dbg !764

19:                                               ; preds = %10
  %20 = load i64, ptr %6, align 8, !dbg !764
  %21 = urem i64 %20, 64, !dbg !764
  %22 = shl i64 1, %21, !dbg !764
  %23 = getelementptr inbounds %struct.cpu_set_t, ptr %4, i32 0, i32 0, !dbg !764
  %24 = getelementptr inbounds [16 x i64], ptr %23, i64 0, i64 0, !dbg !764
  %25 = load i64, ptr %6, align 8, !dbg !764
  %26 = udiv i64 %25, 64, !dbg !764
  %27 = getelementptr inbounds i64, ptr %24, i64 %26, !dbg !764
  %28 = load i64, ptr %27, align 8, !dbg !764
  %29 = or i64 %28, %22, !dbg !764
  store i64 %29, ptr %27, align 8, !dbg !764
  br label %31, !dbg !764

30:                                               ; preds = %10
  br label %31, !dbg !764

31:                                               ; preds = %30, %19
  %32 = phi i64 [ %29, %19 ], [ 0, %30 ], !dbg !764
  store i64 %32, ptr %7, align 8, !dbg !764
  %33 = load i64, ptr %7, align 8, !dbg !764
  %34 = call i32 @sched_setaffinity(i32 noundef 0, i64 noundef 128, ptr noundef %4) #8, !dbg !765
  %35 = icmp slt i32 %34, 0, !dbg !767
  br i1 %35, label %36, label %37, !dbg !768

36:                                               ; preds = %31
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.11, i32 noundef 83, ptr noundef @__PRETTY_FUNCTION__.set_cpu_affinity) #6, !dbg !769
  unreachable, !dbg !769

37:                                               ; preds = %31
  ret void, !dbg !773
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read(ptr noundef %0) #0 !dbg !774 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !775, !DIExpression(), !776)
    #dbg_declare(ptr %3, !777, !DIExpression(), !778)
  %4 = load ptr, ptr %2, align 8, !dbg !779
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !780
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #8, !dbg !781, !srcloc !782
  store i32 %6, ptr %3, align 4, !dbg !781
  %7 = load i32, ptr %3, align 4, !dbg !783
  ret i32 %7, !dbg !784
}

; Function Attrs: nounwind
declare i32 @get_nprocs() #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: nounwind
declare i32 @sched_setaffinity(i32 noundef, i64 noundef, ptr noundef) #1

declare i32 @pthread_join(i64 noundef, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !785 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !786, !DIExpression(), !787)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !788, !DIExpression(), !789)
    #dbg_declare(ptr %5, !790, !DIExpression(), !791)
  %6 = load i32, ptr %4, align 4, !dbg !792
  %7 = load ptr, ptr %3, align 8, !dbg !793
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !794
  %9 = call i32 asm sideeffect "ldr ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.eq 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.ne 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #8, !dbg !795, !srcloc !796
  store i32 %9, ptr %5, align 4, !dbg !795
  %10 = load i32, ptr %5, align 4, !dbg !797
  ret i32 %10, !dbg !798
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { nounwind allocsize(0) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #6 = { cold noreturn nounwind }
attributes #7 = { nounwind allocsize(0) }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!144, !145, !146, !147, !148, !149, !150}
!llvm.ident = !{!151}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_val", scope: !2, file: !52, line: 41, type: !143, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !49, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/queue/bounded_mpmc_check_full.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "e7a44f249222d5a9d3b7afb83d2f87ff")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 9, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "libvsync/include/vsync/queue/internal/bounded_ret.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7f91f7bb79cf6944507caf74a704b2fe")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "QUEUE_BOUNDED_OK", value: 0)
!10 = !DIEnumerator(name: "QUEUE_BOUNDED_FULL", value: 1)
!11 = !DIEnumerator(name: "QUEUE_BOUNDED_EMPTY", value: 2)
!12 = !DIEnumerator(name: "QUEUE_BOUNDED_AGAIN", value: 3)
!13 = !{!14, !19, !22, !23, !24, !41, !46, !48}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 51, baseType: !16)
!15 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !17, line: 18, baseType: !18)
!17 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!18 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 45, baseType: !20)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !21, line: 79, baseType: !18)
!21 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 64)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "run_info_t", file: !26, line: 46, baseType: !27)
!26 = !DIFile(filename: "libvsync/test/include/test/thread_launcher.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6c0e764b4717a6c250de9f7099604c45")
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !26, line: 41, size: 256, elements: !28)
!28 = !{!29, !32, !33, !36}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !27, file: !26, line: 42, baseType: !30, size: 64)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !31, line: 27, baseType: !18)
!31 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!32 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !27, file: !26, line: 43, baseType: !14, size: 64, offset: 64)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "assign_me_to_core", scope: !27, file: !26, line: 44, baseType: !34, size: 8, offset: 128)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !15, line: 52, baseType: !35)
!35 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "run_fun", scope: !27, file: !26, line: 45, baseType: !37, size: 64, offset: 192)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "thread_fun_t", file: !26, line: 39, baseType: !38)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!39 = !DISubroutineType(types: !40)
!40 = !{!22, !22}
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 43, baseType: !42)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !43, line: 26, baseType: !44)
!43 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !45, line: 42, baseType: !7)
!45 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "__cpu_mask", file: !47, line: 32, baseType: !18)
!47 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/cpu-set.h", directory: "", checksumkind: CSK_MD5, checksum: "17a7545349332700080c44ecb63c5e96")
!48 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!49 = !{!50, !57, !62, !68, !73, !78, !80, !85, !0, !103, !106, !108, !113, !118, !123, !128, !133, !138, !141}
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !52, line: 74, type: !53, isLocal: true, isDefinition: true)
!52 = !DIFile(filename: "libvsync/test/queue/bounded_mpmc_check_full.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "e7a44f249222d5a9d3b7afb83d2f87ff")
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 192, elements: !55)
!54 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!55 = !{!56}
!56 = !DISubrange(count: 24)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !52, line: 74, type: !59, isLocal: true, isDefinition: true)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 408, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 51)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !52, line: 74, type: !64, isLocal: true, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 120, elements: !66)
!65 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !54)
!66 = !{!67}
!67 = !DISubrange(count: 15)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !52, line: 79, type: !70, isLocal: true, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 176, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 22)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(scope: null, file: !52, line: 80, type: !75, isLocal: true, isDefinition: true)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 208, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 26)
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(scope: null, file: !52, line: 88, type: !75, isLocal: true, isDefinition: true)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(name: "g_buf", scope: !2, file: !52, line: 39, type: !82, isLocal: false, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 576000, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 9000)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !52, line: 40, type: !87, isLocal: false, isDefinition: true)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_mpmc_t", file: !88, line: 40, baseType: !89)
!88 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_mpmc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0ec10f013cd01e09b89287774515690b")
!89 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bounded_mpmc_s", file: !88, line: 31, size: 256, elements: !90)
!90 = !{!91, !97, !98, !99, !100, !102}
!91 = !DIDerivedType(tag: DW_TAG_member, name: "phead", scope: !89, file: !88, line: 32, baseType: !92, size: 32, align: 32)
!92 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !93, line: 35, baseType: !94)
!93 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!94 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !93, line: 33, size: 32, align: 32, elements: !95)
!95 = !{!96}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !94, file: !93, line: 34, baseType: !41, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "ptail", scope: !89, file: !88, line: 33, baseType: !92, size: 32, align: 32, offset: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "chead", scope: !89, file: !88, line: 35, baseType: !92, size: 32, align: 32, offset: 64)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "ctail", scope: !89, file: !88, line: 36, baseType: !92, size: 32, align: 32, offset: 96)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !89, file: !88, line: 38, baseType: !101, size: 64, offset: 128)
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !89, file: !88, line: 39, baseType: !41, size: 32, offset: 192)
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(scope: null, file: !88, line: 52, type: !105, isLocal: true, isDefinition: true)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 120, elements: !66)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !88, line: 52, type: !70, isLocal: true, isDefinition: true)
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(scope: null, file: !88, line: 52, type: !110, isLocal: true, isDefinition: true)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 392, elements: !111)
!111 = !{!112}
!112 = !DISubrange(count: 49)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(scope: null, file: !88, line: 52, type: !115, isLocal: true, isDefinition: true)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 488, elements: !116)
!116 = !{!117}
!117 = !DISubrange(count: 61)
!118 = !DIGlobalVariableExpression(var: !119, expr: !DIExpression())
!119 = distinct !DIGlobalVariable(scope: null, file: !88, line: 53, type: !120, isLocal: true, isDefinition: true)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 152, elements: !121)
!121 = !{!122}
!122 = !DISubrange(count: 19)
!123 = !DIGlobalVariableExpression(var: !124, expr: !DIExpression())
!124 = distinct !DIGlobalVariable(scope: null, file: !88, line: 53, type: !125, isLocal: true, isDefinition: true)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 248, elements: !126)
!126 = !{!127}
!127 = !DISubrange(count: 31)
!128 = !DIGlobalVariableExpression(var: !129, expr: !DIExpression())
!129 = distinct !DIGlobalVariable(scope: null, file: !26, line: 83, type: !130, isLocal: true, isDefinition: true)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 240, elements: !131)
!131 = !{!132}
!132 = !DISubrange(count: 30)
!133 = !DIGlobalVariableExpression(var: !134, expr: !DIExpression())
!134 = distinct !DIGlobalVariable(scope: null, file: !26, line: 83, type: !135, isLocal: true, isDefinition: true)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 400, elements: !136)
!136 = !{!137}
!137 = !DISubrange(count: 50)
!138 = !DIGlobalVariableExpression(var: !139, expr: !DIExpression())
!139 = distinct !DIGlobalVariable(scope: null, file: !26, line: 83, type: !140, isLocal: true, isDefinition: true)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 248, elements: !126)
!141 = !DIGlobalVariableExpression(var: !142, expr: !DIExpression())
!142 = distinct !DIGlobalVariable(name: "g_go", scope: !2, file: !26, line: 33, type: !92, isLocal: true, isDefinition: true)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 576000, elements: !83)
!144 = !{i32 7, !"Dwarf Version", i32 5}
!145 = !{i32 2, !"Debug Info Version", i32 3}
!146 = !{i32 1, !"wchar_size", i32 4}
!147 = !{i32 8, !"PIC Level", i32 2}
!148 = !{i32 7, !"PIE Level", i32 2}
!149 = !{i32 7, !"uwtable", i32 2}
!150 = !{i32 7, !"frame-pointer", i32 1}
!151 = !{!"Debian clang version 19.1.7 (3+b1)"}
!152 = distinct !DISubprogram(name: "writer", scope: !52, file: !52, line: 44, type: !39, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !153)
!153 = !{}
!154 = !DILocalVariable(name: "arg", arg: 1, scope: !152, file: !52, line: 44, type: !22)
!155 = !DILocation(line: 44, column: 14, scope: !152)
!156 = !DILocalVariable(name: "tid", scope: !152, file: !52, line: 46, type: !14)
!157 = !DILocation(line: 46, column: 13, scope: !152)
!158 = !DILocation(line: 46, column: 40, scope: !152)
!159 = !DILocation(line: 46, column: 28, scope: !152)
!160 = !DILocalVariable(name: "xbo", scope: !152, file: !52, line: 48, type: !161)
!161 = !DIDerivedType(tag: DW_TAG_typedef, name: "xbo_t", file: !162, line: 49, baseType: !163)
!162 = !DIFile(filename: "libvsync/include/vsync/utils/xbo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "84aa17cfb54b01dfe80c8934c3eb1805")
!163 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "xbo_s", file: !162, line: 45, size: 128, elements: !164)
!164 = !{!165, !166, !167, !168}
!165 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !163, file: !162, line: 46, baseType: !41, size: 32)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !163, file: !162, line: 46, baseType: !41, size: 32, offset: 32)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "factor", scope: !163, file: !162, line: 47, baseType: !41, size: 32, offset: 64)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !163, file: !162, line: 48, baseType: !41, size: 32, offset: 96)
!169 = !DILocation(line: 48, column: 11, scope: !152)
!170 = !DILocation(line: 49, column: 5, scope: !152)
!171 = !DILocalVariable(name: "i", scope: !172, file: !52, line: 51, type: !14)
!172 = distinct !DILexicalBlock(scope: !152, file: !52, line: 51, column: 5)
!173 = !DILocation(line: 51, column: 18, scope: !172)
!174 = !DILocation(line: 51, column: 10, scope: !172)
!175 = !DILocation(line: 51, column: 25, scope: !176)
!176 = distinct !DILexicalBlock(scope: !172, file: !52, line: 51, column: 5)
!177 = !DILocation(line: 51, column: 27, scope: !176)
!178 = !DILocation(line: 51, column: 5, scope: !172)
!179 = !DILocalVariable(name: "idx", scope: !180, file: !52, line: 52, type: !14)
!180 = distinct !DILexicalBlock(scope: !176, file: !52, line: 51, column: 42)
!181 = !DILocation(line: 52, column: 17, scope: !180)
!182 = !DILocation(line: 52, column: 23, scope: !180)
!183 = !DILocation(line: 52, column: 27, scope: !180)
!184 = !DILocation(line: 52, column: 38, scope: !180)
!185 = !DILocation(line: 52, column: 36, scope: !180)
!186 = !DILocation(line: 53, column: 23, scope: !180)
!187 = !DILocation(line: 53, column: 27, scope: !180)
!188 = !DILocation(line: 53, column: 56, scope: !180)
!189 = !DILocation(line: 53, column: 54, scope: !180)
!190 = !DILocation(line: 53, column: 58, scope: !180)
!191 = !DILocation(line: 53, column: 15, scope: !180)
!192 = !DILocation(line: 53, column: 9, scope: !180)
!193 = !DILocation(line: 53, column: 21, scope: !180)
!194 = !DILocation(line: 54, column: 9, scope: !180)
!195 = !DILocation(line: 54, column: 50, scope: !180)
!196 = !DILocation(line: 54, column: 44, scope: !180)
!197 = !DILocation(line: 54, column: 16, scope: !180)
!198 = !DILocation(line: 54, column: 56, scope: !180)
!199 = !DILocation(line: 55, column: 13, scope: !200)
!200 = distinct !DILexicalBlock(scope: !180, file: !52, line: 54, column: 77)
!201 = distinct !{!201, !194, !202, !203}
!202 = !DILocation(line: 56, column: 9, scope: !180)
!203 = !{!"llvm.loop.mustprogress"}
!204 = !DILocation(line: 57, column: 9, scope: !180)
!205 = !DILocation(line: 58, column: 5, scope: !180)
!206 = !DILocation(line: 51, column: 38, scope: !176)
!207 = !DILocation(line: 51, column: 5, scope: !176)
!208 = distinct !{!208, !178, !209, !203}
!209 = !DILocation(line: 58, column: 5, scope: !172)
!210 = !DILocation(line: 59, column: 5, scope: !152)
!211 = distinct !DISubprogram(name: "xbo_init", scope: !162, file: !162, line: 65, type: !212, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!212 = !DISubroutineType(types: !213)
!213 = !{null, !214, !41, !41, !41}
!214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !161, size: 64)
!215 = !DILocalVariable(name: "xbo", arg: 1, scope: !211, file: !162, line: 65, type: !214)
!216 = !DILocation(line: 65, column: 17, scope: !211)
!217 = !DILocalVariable(name: "min", arg: 2, scope: !211, file: !162, line: 65, type: !41)
!218 = !DILocation(line: 65, column: 32, scope: !211)
!219 = !DILocalVariable(name: "max", arg: 3, scope: !211, file: !162, line: 65, type: !41)
!220 = !DILocation(line: 65, column: 47, scope: !211)
!221 = !DILocalVariable(name: "factor", arg: 4, scope: !211, file: !162, line: 65, type: !41)
!222 = !DILocation(line: 65, column: 62, scope: !211)
!223 = !DILocation(line: 68, column: 29, scope: !211)
!224 = !DILocation(line: 68, column: 16, scope: !211)
!225 = !DILocation(line: 68, column: 21, scope: !211)
!226 = !DILocation(line: 68, column: 27, scope: !211)
!227 = !DILocation(line: 68, column: 5, scope: !211)
!228 = !DILocation(line: 68, column: 10, scope: !211)
!229 = !DILocation(line: 68, column: 14, scope: !211)
!230 = !DILocation(line: 69, column: 29, scope: !211)
!231 = !DILocation(line: 69, column: 5, scope: !211)
!232 = !DILocation(line: 69, column: 10, scope: !211)
!233 = !DILocation(line: 69, column: 27, scope: !211)
!234 = !DILocation(line: 70, column: 29, scope: !211)
!235 = !DILocation(line: 70, column: 5, scope: !211)
!236 = !DILocation(line: 70, column: 10, scope: !211)
!237 = !DILocation(line: 70, column: 27, scope: !211)
!238 = !DILocation(line: 72, column: 1, scope: !211)
!239 = distinct !DISubprogram(name: "bounded_mpmc_enq", scope: !88, file: !88, line: 75, type: !240, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!240 = !DISubroutineType(types: !241)
!241 = !{!242, !243, !22}
!242 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_ret_t", file: !6, line: 14, baseType: !5)
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 64)
!244 = !DILocalVariable(name: "q", arg: 1, scope: !239, file: !88, line: 75, type: !243)
!245 = !DILocation(line: 75, column: 34, scope: !239)
!246 = !DILocalVariable(name: "v", arg: 2, scope: !239, file: !88, line: 75, type: !22)
!247 = !DILocation(line: 75, column: 43, scope: !239)
!248 = !DILocalVariable(name: "curr", scope: !239, file: !88, line: 77, type: !41)
!249 = !DILocation(line: 77, column: 15, scope: !239)
!250 = !DILocalVariable(name: "next", scope: !239, file: !88, line: 77, type: !41)
!251 = !DILocation(line: 77, column: 21, scope: !239)
!252 = !DILocation(line: 80, column: 32, scope: !239)
!253 = !DILocation(line: 80, column: 35, scope: !239)
!254 = !DILocation(line: 80, column: 12, scope: !239)
!255 = !DILocation(line: 80, column: 10, scope: !239)
!256 = !DILocation(line: 81, column: 9, scope: !257)
!257 = distinct !DILexicalBlock(scope: !239, file: !88, line: 81, column: 9)
!258 = !DILocation(line: 81, column: 36, scope: !257)
!259 = !DILocation(line: 81, column: 39, scope: !257)
!260 = !DILocation(line: 81, column: 16, scope: !257)
!261 = !DILocation(line: 81, column: 14, scope: !257)
!262 = !DILocation(line: 81, column: 49, scope: !257)
!263 = !DILocation(line: 81, column: 52, scope: !257)
!264 = !DILocation(line: 81, column: 46, scope: !257)
!265 = !DILocation(line: 81, column: 9, scope: !239)
!266 = !DILocation(line: 82, column: 9, scope: !267)
!267 = distinct !DILexicalBlock(scope: !257, file: !88, line: 81, column: 58)
!268 = !DILocation(line: 84, column: 12, scope: !239)
!269 = !DILocation(line: 84, column: 17, scope: !239)
!270 = !DILocation(line: 84, column: 10, scope: !239)
!271 = !DILocation(line: 85, column: 32, scope: !272)
!272 = distinct !DILexicalBlock(scope: !239, file: !88, line: 85, column: 9)
!273 = !DILocation(line: 85, column: 35, scope: !272)
!274 = !DILocation(line: 85, column: 42, scope: !272)
!275 = !DILocation(line: 85, column: 48, scope: !272)
!276 = !DILocation(line: 85, column: 9, scope: !272)
!277 = !DILocation(line: 85, column: 57, scope: !272)
!278 = !DILocation(line: 85, column: 54, scope: !272)
!279 = !DILocation(line: 85, column: 9, scope: !239)
!280 = !DILocation(line: 86, column: 9, scope: !281)
!281 = distinct !DILexicalBlock(scope: !272, file: !88, line: 85, column: 63)
!282 = !DILocation(line: 89, column: 30, scope: !239)
!283 = !DILocation(line: 89, column: 5, scope: !239)
!284 = !DILocation(line: 89, column: 8, scope: !239)
!285 = !DILocation(line: 89, column: 12, scope: !239)
!286 = !DILocation(line: 89, column: 19, scope: !239)
!287 = !DILocation(line: 89, column: 22, scope: !239)
!288 = !DILocation(line: 89, column: 17, scope: !239)
!289 = !DILocation(line: 89, column: 28, scope: !239)
!290 = !DILocation(line: 92, column: 29, scope: !239)
!291 = !DILocation(line: 92, column: 32, scope: !239)
!292 = !DILocation(line: 92, column: 39, scope: !239)
!293 = !DILocation(line: 92, column: 5, scope: !239)
!294 = !DILocation(line: 93, column: 26, scope: !239)
!295 = !DILocation(line: 93, column: 29, scope: !239)
!296 = !DILocation(line: 93, column: 36, scope: !239)
!297 = !DILocation(line: 93, column: 5, scope: !239)
!298 = !DILocation(line: 95, column: 5, scope: !239)
!299 = !DILocation(line: 96, column: 1, scope: !239)
!300 = distinct !DISubprogram(name: "xbo_backoff", scope: !162, file: !162, line: 84, type: !301, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!301 = !DISubroutineType(types: !302)
!302 = !{null, !214, !303, !303}
!303 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !304, size: 64)
!304 = !DIDerivedType(tag: DW_TAG_typedef, name: "xbo_cb", file: !162, line: 43, baseType: !305)
!305 = !DISubroutineType(types: !306)
!306 = !{!307}
!307 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!308 = !DILocalVariable(name: "xbo", arg: 1, scope: !300, file: !162, line: 84, type: !214)
!309 = !DILocation(line: 84, column: 20, scope: !300)
!310 = !DILocalVariable(name: "nop", arg: 2, scope: !300, file: !162, line: 84, type: !303)
!311 = !DILocation(line: 84, column: 33, scope: !300)
!312 = !DILocalVariable(name: "cb", arg: 3, scope: !300, file: !162, line: 84, type: !303)
!313 = !DILocation(line: 84, column: 46, scope: !300)
!314 = !DILocalVariable(name: "i", scope: !315, file: !162, line: 87, type: !41)
!315 = distinct !DILexicalBlock(scope: !300, file: !162, line: 87, column: 5)
!316 = !DILocation(line: 87, column: 20, scope: !315)
!317 = !DILocation(line: 87, column: 10, scope: !315)
!318 = !DILocation(line: 87, column: 27, scope: !319)
!319 = distinct !DILexicalBlock(scope: !315, file: !162, line: 87, column: 5)
!320 = !DILocation(line: 87, column: 31, scope: !319)
!321 = !DILocation(line: 87, column: 36, scope: !319)
!322 = !DILocation(line: 87, column: 29, scope: !319)
!323 = !DILocation(line: 87, column: 5, scope: !315)
!324 = !DILocation(line: 88, column: 9, scope: !325)
!325 = distinct !DILexicalBlock(scope: !319, file: !162, line: 87, column: 46)
!326 = !DILocation(line: 89, column: 5, scope: !325)
!327 = !DILocation(line: 87, column: 41, scope: !319)
!328 = !DILocation(line: 87, column: 5, scope: !319)
!329 = distinct !{!329, !323, !330, !203}
!330 = !DILocation(line: 89, column: 5, scope: !315)
!331 = !DILocation(line: 91, column: 18, scope: !300)
!332 = !DILocation(line: 91, column: 23, scope: !300)
!333 = !DILocation(line: 91, column: 29, scope: !300)
!334 = !DILocation(line: 91, column: 40, scope: !300)
!335 = !DILocation(line: 91, column: 45, scope: !300)
!336 = !DILocation(line: 91, column: 53, scope: !300)
!337 = !DILocation(line: 91, column: 58, scope: !300)
!338 = !DILocation(line: 91, column: 51, scope: !300)
!339 = !DILocation(line: 91, column: 5, scope: !300)
!340 = !DILocation(line: 91, column: 10, scope: !300)
!341 = !DILocation(line: 91, column: 16, scope: !300)
!342 = !DILocation(line: 93, column: 9, scope: !343)
!343 = distinct !DILexicalBlock(scope: !300, file: !162, line: 93, column: 9)
!344 = !DILocation(line: 93, column: 14, scope: !343)
!345 = !DILocation(line: 93, column: 22, scope: !343)
!346 = !DILocation(line: 93, column: 27, scope: !343)
!347 = !DILocation(line: 93, column: 20, scope: !343)
!348 = !DILocation(line: 93, column: 9, scope: !300)
!349 = !DILocation(line: 94, column: 22, scope: !350)
!350 = distinct !DILexicalBlock(scope: !343, file: !162, line: 93, column: 32)
!351 = !DILocation(line: 94, column: 27, scope: !350)
!352 = !DILocation(line: 94, column: 9, scope: !350)
!353 = !DILocation(line: 94, column: 14, scope: !350)
!354 = !DILocation(line: 94, column: 20, scope: !350)
!355 = !DILocation(line: 95, column: 9, scope: !350)
!356 = !DILocation(line: 96, column: 5, scope: !350)
!357 = !DILocation(line: 98, column: 1, scope: !300)
!358 = distinct !DISubprogram(name: "xbo_nop", scope: !162, file: !162, line: 115, type: !305, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!359 = !DILocalVariable(name: "k", scope: !358, file: !162, line: 117, type: !360)
!360 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !307)
!361 = !DILocation(line: 117, column: 18, scope: !358)
!362 = !DILocation(line: 118, column: 12, scope: !358)
!363 = !DILocation(line: 118, column: 5, scope: !358)
!364 = distinct !DISubprogram(name: "xbo_reset", scope: !162, file: !162, line: 106, type: !365, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!365 = !DISubroutineType(types: !366)
!366 = !{null, !214}
!367 = !DILocalVariable(name: "xbo", arg: 1, scope: !364, file: !162, line: 106, type: !214)
!368 = !DILocation(line: 106, column: 18, scope: !364)
!369 = !DILocation(line: 109, column: 18, scope: !364)
!370 = !DILocation(line: 109, column: 23, scope: !364)
!371 = !DILocation(line: 109, column: 5, scope: !364)
!372 = !DILocation(line: 109, column: 10, scope: !364)
!373 = !DILocation(line: 109, column: 16, scope: !364)
!374 = !DILocation(line: 111, column: 1, scope: !364)
!375 = distinct !DISubprogram(name: "main", scope: !52, file: !52, line: 63, type: !305, scopeLine: 64, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !153)
!376 = !DILocalVariable(name: "ret", scope: !375, file: !52, line: 65, type: !242)
!377 = !DILocation(line: 65, column: 19, scope: !375)
!378 = !DILocation(line: 67, column: 5, scope: !375)
!379 = !DILocation(line: 69, column: 5, scope: !375)
!380 = !DILocalVariable(name: "r", scope: !375, file: !52, line: 71, type: !22)
!381 = !DILocation(line: 71, column: 11, scope: !375)
!382 = !DILocation(line: 73, column: 11, scope: !375)
!383 = !DILocation(line: 73, column: 9, scope: !375)
!384 = !DILocation(line: 74, column: 5, scope: !385)
!385 = distinct !DILexicalBlock(scope: !386, file: !52, line: 74, column: 5)
!386 = distinct !DILexicalBlock(scope: !375, file: !52, line: 74, column: 5)
!387 = !DILocation(line: 74, column: 5, scope: !386)
!388 = !DILocalVariable(name: "dequeued", scope: !375, file: !52, line: 77, type: !14)
!389 = !DILocation(line: 77, column: 13, scope: !375)
!390 = !DILocation(line: 77, column: 37, scope: !375)
!391 = !DILocation(line: 77, column: 24, scope: !375)
!392 = !DILocation(line: 79, column: 5, scope: !393)
!393 = distinct !DILexicalBlock(scope: !394, file: !52, line: 79, column: 5)
!394 = distinct !DILexicalBlock(scope: !375, file: !52, line: 79, column: 5)
!395 = !DILocation(line: 79, column: 5, scope: !394)
!396 = !DILocation(line: 80, column: 5, scope: !397)
!397 = distinct !DILexicalBlock(scope: !398, file: !52, line: 80, column: 5)
!398 = distinct !DILexicalBlock(scope: !375, file: !52, line: 80, column: 5)
!399 = !DILocation(line: 80, column: 5, scope: !398)
!400 = !DILocation(line: 83, column: 11, scope: !375)
!401 = !DILocation(line: 83, column: 9, scope: !375)
!402 = !DILocation(line: 84, column: 5, scope: !403)
!403 = distinct !DILexicalBlock(scope: !404, file: !52, line: 84, column: 5)
!404 = distinct !DILexicalBlock(scope: !375, file: !52, line: 84, column: 5)
!405 = !DILocation(line: 84, column: 5, scope: !404)
!406 = !DILocation(line: 87, column: 11, scope: !375)
!407 = !DILocation(line: 87, column: 9, scope: !375)
!408 = !DILocation(line: 88, column: 5, scope: !409)
!409 = distinct !DILexicalBlock(scope: !410, file: !52, line: 88, column: 5)
!410 = distinct !DILexicalBlock(scope: !375, file: !52, line: 88, column: 5)
!411 = !DILocation(line: 88, column: 5, scope: !410)
!412 = !DILocation(line: 90, column: 5, scope: !375)
!413 = !DILocation(line: 90, column: 5, scope: !414)
!414 = distinct !DILexicalBlock(scope: !375, file: !52, line: 90, column: 5)
!415 = !DILocation(line: 90, column: 5, scope: !416)
!416 = distinct !DILexicalBlock(scope: !414, file: !52, line: 90, column: 5)
!417 = !DILocation(line: 90, column: 5, scope: !418)
!418 = distinct !DILexicalBlock(scope: !416, file: !52, line: 90, column: 5)
!419 = !DILocation(line: 90, column: 5, scope: !420)
!420 = distinct !DILexicalBlock(scope: !418, file: !52, line: 90, column: 5)
!421 = !DILocation(line: 92, column: 5, scope: !375)
!422 = distinct !DISubprogram(name: "bounded_mpmc_init", scope: !88, file: !88, line: 50, type: !423, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!423 = !DISubroutineType(types: !424)
!424 = !{null, !243, !101, !41}
!425 = !DILocalVariable(name: "q", arg: 1, scope: !422, file: !88, line: 50, type: !243)
!426 = !DILocation(line: 50, column: 35, scope: !422)
!427 = !DILocalVariable(name: "b", arg: 2, scope: !422, file: !88, line: 50, type: !101)
!428 = !DILocation(line: 50, column: 45, scope: !422)
!429 = !DILocalVariable(name: "s", arg: 3, scope: !422, file: !88, line: 50, type: !41)
!430 = !DILocation(line: 50, column: 58, scope: !422)
!431 = !DILocation(line: 52, column: 5, scope: !432)
!432 = distinct !DILexicalBlock(scope: !433, file: !88, line: 52, column: 5)
!433 = distinct !DILexicalBlock(scope: !422, file: !88, line: 52, column: 5)
!434 = !DILocation(line: 52, column: 5, scope: !433)
!435 = !DILocation(line: 53, column: 5, scope: !436)
!436 = distinct !DILexicalBlock(scope: !437, file: !88, line: 53, column: 5)
!437 = distinct !DILexicalBlock(scope: !422, file: !88, line: 53, column: 5)
!438 = !DILocation(line: 53, column: 5, scope: !437)
!439 = !DILocation(line: 55, column: 15, scope: !422)
!440 = !DILocation(line: 55, column: 5, scope: !422)
!441 = !DILocation(line: 55, column: 8, scope: !422)
!442 = !DILocation(line: 55, column: 13, scope: !422)
!443 = !DILocation(line: 56, column: 15, scope: !422)
!444 = !DILocation(line: 56, column: 5, scope: !422)
!445 = !DILocation(line: 56, column: 8, scope: !422)
!446 = !DILocation(line: 56, column: 13, scope: !422)
!447 = !DILocation(line: 57, column: 21, scope: !422)
!448 = !DILocation(line: 57, column: 24, scope: !422)
!449 = !DILocation(line: 57, column: 5, scope: !422)
!450 = !DILocation(line: 58, column: 21, scope: !422)
!451 = !DILocation(line: 58, column: 24, scope: !422)
!452 = !DILocation(line: 58, column: 5, scope: !422)
!453 = !DILocation(line: 59, column: 21, scope: !422)
!454 = !DILocation(line: 59, column: 24, scope: !422)
!455 = !DILocation(line: 59, column: 5, scope: !422)
!456 = !DILocation(line: 60, column: 21, scope: !422)
!457 = !DILocation(line: 60, column: 24, scope: !422)
!458 = !DILocation(line: 60, column: 5, scope: !422)
!459 = !DILocation(line: 61, column: 1, scope: !422)
!460 = distinct !DISubprogram(name: "launch_threads", scope: !26, file: !26, line: 119, type: !461, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!461 = !DISubroutineType(types: !462)
!462 = !{null, !14, !37}
!463 = !DILocalVariable(name: "thread_count", arg: 1, scope: !460, file: !26, line: 119, type: !14)
!464 = !DILocation(line: 119, column: 24, scope: !460)
!465 = !DILocalVariable(name: "fun", arg: 2, scope: !460, file: !26, line: 119, type: !37)
!466 = !DILocation(line: 119, column: 51, scope: !460)
!467 = !DILocalVariable(name: "threads", scope: !460, file: !26, line: 121, type: !24)
!468 = !DILocation(line: 121, column: 17, scope: !460)
!469 = !DILocation(line: 121, column: 55, scope: !460)
!470 = !DILocation(line: 121, column: 53, scope: !460)
!471 = !DILocation(line: 121, column: 27, scope: !460)
!472 = !DILocation(line: 123, column: 20, scope: !460)
!473 = !DILocation(line: 123, column: 29, scope: !460)
!474 = !DILocation(line: 123, column: 43, scope: !460)
!475 = !DILocation(line: 123, column: 5, scope: !460)
!476 = !DILocation(line: 125, column: 19, scope: !460)
!477 = !DILocation(line: 125, column: 28, scope: !460)
!478 = !DILocation(line: 125, column: 5, scope: !460)
!479 = !DILocation(line: 127, column: 10, scope: !460)
!480 = !DILocation(line: 127, column: 5, scope: !460)
!481 = !DILocation(line: 128, column: 1, scope: !460)
!482 = distinct !DISubprogram(name: "bounded_mpmc_deq", scope: !88, file: !88, line: 111, type: !483, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!483 = !DISubroutineType(types: !484)
!484 = !{!242, !243, !101}
!485 = !DILocalVariable(name: "q", arg: 1, scope: !482, file: !88, line: 111, type: !243)
!486 = !DILocation(line: 111, column: 34, scope: !482)
!487 = !DILocalVariable(name: "v", arg: 2, scope: !482, file: !88, line: 111, type: !101)
!488 = !DILocation(line: 111, column: 44, scope: !482)
!489 = !DILocalVariable(name: "curr", scope: !482, file: !88, line: 113, type: !41)
!490 = !DILocation(line: 113, column: 15, scope: !482)
!491 = !DILocalVariable(name: "next", scope: !482, file: !88, line: 113, type: !41)
!492 = !DILocation(line: 113, column: 21, scope: !482)
!493 = !DILocation(line: 116, column: 32, scope: !482)
!494 = !DILocation(line: 116, column: 35, scope: !482)
!495 = !DILocation(line: 116, column: 12, scope: !482)
!496 = !DILocation(line: 116, column: 10, scope: !482)
!497 = !DILocation(line: 117, column: 12, scope: !482)
!498 = !DILocation(line: 117, column: 17, scope: !482)
!499 = !DILocation(line: 117, column: 10, scope: !482)
!500 = !DILocation(line: 118, column: 9, scope: !501)
!501 = distinct !DILexicalBlock(scope: !482, file: !88, line: 118, column: 9)
!502 = !DILocation(line: 118, column: 37, scope: !501)
!503 = !DILocation(line: 118, column: 40, scope: !501)
!504 = !DILocation(line: 118, column: 17, scope: !501)
!505 = !DILocation(line: 118, column: 14, scope: !501)
!506 = !DILocation(line: 118, column: 9, scope: !482)
!507 = !DILocation(line: 119, column: 9, scope: !508)
!508 = distinct !DILexicalBlock(scope: !501, file: !88, line: 118, column: 48)
!509 = !DILocation(line: 121, column: 32, scope: !510)
!510 = distinct !DILexicalBlock(scope: !482, file: !88, line: 121, column: 9)
!511 = !DILocation(line: 121, column: 35, scope: !510)
!512 = !DILocation(line: 121, column: 42, scope: !510)
!513 = !DILocation(line: 121, column: 48, scope: !510)
!514 = !DILocation(line: 121, column: 9, scope: !510)
!515 = !DILocation(line: 121, column: 57, scope: !510)
!516 = !DILocation(line: 121, column: 54, scope: !510)
!517 = !DILocation(line: 121, column: 9, scope: !482)
!518 = !DILocation(line: 122, column: 9, scope: !519)
!519 = distinct !DILexicalBlock(scope: !510, file: !88, line: 121, column: 63)
!520 = !DILocation(line: 125, column: 10, scope: !482)
!521 = !DILocation(line: 125, column: 13, scope: !482)
!522 = !DILocation(line: 125, column: 17, scope: !482)
!523 = !DILocation(line: 125, column: 24, scope: !482)
!524 = !DILocation(line: 125, column: 27, scope: !482)
!525 = !DILocation(line: 125, column: 22, scope: !482)
!526 = !DILocation(line: 125, column: 6, scope: !482)
!527 = !DILocation(line: 125, column: 8, scope: !482)
!528 = !DILocation(line: 128, column: 29, scope: !482)
!529 = !DILocation(line: 128, column: 32, scope: !482)
!530 = !DILocation(line: 128, column: 39, scope: !482)
!531 = !DILocation(line: 128, column: 5, scope: !482)
!532 = !DILocation(line: 129, column: 26, scope: !482)
!533 = !DILocation(line: 129, column: 29, scope: !482)
!534 = !DILocation(line: 129, column: 36, scope: !482)
!535 = !DILocation(line: 129, column: 5, scope: !482)
!536 = !DILocation(line: 131, column: 5, scope: !482)
!537 = !DILocation(line: 132, column: 1, scope: !482)
!538 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !539, file: !539, line: 86, type: !540, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!539 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!540 = !DISubroutineType(types: !541)
!541 = !{!41, !542}
!542 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !543, size: 64)
!543 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !92)
!544 = !DILocalVariable(name: "a", arg: 1, scope: !538, file: !539, line: 86, type: !542)
!545 = !DILocation(line: 86, column: 39, scope: !538)
!546 = !DILocalVariable(name: "val", scope: !538, file: !539, line: 88, type: !41)
!547 = !DILocation(line: 88, column: 15, scope: !538)
!548 = !DILocation(line: 91, column: 32, scope: !538)
!549 = !DILocation(line: 91, column: 35, scope: !538)
!550 = !DILocation(line: 89, column: 5, scope: !538)
!551 = !{i64 649190}
!552 = !DILocation(line: 93, column: 12, scope: !538)
!553 = !DILocation(line: 93, column: 5, scope: !538)
!554 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !539, file: !539, line: 102, type: !540, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!555 = !DILocalVariable(name: "a", arg: 1, scope: !554, file: !539, line: 102, type: !542)
!556 = !DILocation(line: 102, column: 39, scope: !554)
!557 = !DILocalVariable(name: "val", scope: !554, file: !539, line: 104, type: !41)
!558 = !DILocation(line: 104, column: 15, scope: !554)
!559 = !DILocation(line: 107, column: 32, scope: !554)
!560 = !DILocation(line: 107, column: 35, scope: !554)
!561 = !DILocation(line: 105, column: 5, scope: !554)
!562 = !{i64 649692}
!563 = !DILocation(line: 109, column: 12, scope: !554)
!564 = !DILocation(line: 109, column: 5, scope: !554)
!565 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rel", scope: !566, file: !566, line: 337, type: !567, scopeLine: 338, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!566 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!567 = !DISubroutineType(types: !568)
!568 = !{!41, !569, !41, !41}
!569 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 64)
!570 = !DILocalVariable(name: "a", arg: 1, scope: !565, file: !566, line: 337, type: !569)
!571 = !DILocation(line: 337, column: 36, scope: !565)
!572 = !DILocalVariable(name: "e", arg: 2, scope: !565, file: !566, line: 337, type: !41)
!573 = !DILocation(line: 337, column: 49, scope: !565)
!574 = !DILocalVariable(name: "v", arg: 3, scope: !565, file: !566, line: 337, type: !41)
!575 = !DILocation(line: 337, column: 62, scope: !565)
!576 = !DILocalVariable(name: "oldv", scope: !565, file: !566, line: 339, type: !41)
!577 = !DILocation(line: 339, column: 15, scope: !565)
!578 = !DILocalVariable(name: "tmp", scope: !565, file: !566, line: 340, type: !41)
!579 = !DILocation(line: 340, column: 15, scope: !565)
!580 = !DILocation(line: 351, column: 22, scope: !565)
!581 = !DILocation(line: 351, column: 36, scope: !565)
!582 = !DILocation(line: 351, column: 48, scope: !565)
!583 = !DILocation(line: 351, column: 51, scope: !565)
!584 = !DILocation(line: 341, column: 5, scope: !565)
!585 = !{i64 715373, i64 715407, i64 715422, i64 715454, i64 715488, i64 715508, i64 715551, i64 715580}
!586 = !DILocation(line: 353, column: 12, scope: !565)
!587 = !DILocation(line: 353, column: 5, scope: !565)
!588 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !539, file: !539, line: 620, type: !589, scopeLine: 621, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!589 = !DISubroutineType(types: !590)
!590 = !{!41, !542, !41}
!591 = !DILocalVariable(name: "a", arg: 1, scope: !588, file: !539, line: 620, type: !542)
!592 = !DILocation(line: 620, column: 43, scope: !588)
!593 = !DILocalVariable(name: "v", arg: 2, scope: !588, file: !539, line: 620, type: !41)
!594 = !DILocation(line: 620, column: 56, scope: !588)
!595 = !DILocalVariable(name: "val", scope: !588, file: !539, line: 622, type: !41)
!596 = !DILocation(line: 622, column: 15, scope: !588)
!597 = !DILocation(line: 636, column: 21, scope: !588)
!598 = !DILocation(line: 636, column: 33, scope: !588)
!599 = !DILocation(line: 636, column: 36, scope: !588)
!600 = !DILocation(line: 623, column: 5, scope: !588)
!601 = !{i64 664573, i64 664605, i64 664638, i64 664658, i64 664675, i64 664696, i64 664711, i64 664727, i64 664759, i64 664793, i64 664813}
!602 = !DILocation(line: 638, column: 12, scope: !588)
!603 = !DILocation(line: 638, column: 5, scope: !588)
!604 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !539, file: !539, line: 228, type: !605, scopeLine: 229, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!605 = !DISubroutineType(types: !606)
!606 = !{null, !569, !41}
!607 = !DILocalVariable(name: "a", arg: 1, scope: !604, file: !539, line: 228, type: !569)
!608 = !DILocation(line: 228, column: 34, scope: !604)
!609 = !DILocalVariable(name: "v", arg: 2, scope: !604, file: !539, line: 228, type: !41)
!610 = !DILocation(line: 228, column: 47, scope: !604)
!611 = !DILocation(line: 232, column: 32, scope: !604)
!612 = !DILocation(line: 232, column: 44, scope: !604)
!613 = !DILocation(line: 232, column: 47, scope: !604)
!614 = !DILocation(line: 230, column: 5, scope: !604)
!615 = !{i64 653606}
!616 = !DILocation(line: 234, column: 1, scope: !604)
!617 = distinct !DISubprogram(name: "vatomic32_init", scope: !618, file: !618, line: 4190, type: !605, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!618 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!619 = !DILocalVariable(name: "a", arg: 1, scope: !617, file: !618, line: 4190, type: !569)
!620 = !DILocation(line: 4190, column: 29, scope: !617)
!621 = !DILocalVariable(name: "v", arg: 2, scope: !617, file: !618, line: 4190, type: !41)
!622 = !DILocation(line: 4190, column: 42, scope: !617)
!623 = !DILocation(line: 4192, column: 21, scope: !617)
!624 = !DILocation(line: 4192, column: 24, scope: !617)
!625 = !DILocation(line: 4192, column: 5, scope: !617)
!626 = !DILocation(line: 4193, column: 1, scope: !617)
!627 = distinct !DISubprogram(name: "vatomic32_write", scope: !539, file: !539, line: 214, type: !605, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!628 = !DILocalVariable(name: "a", arg: 1, scope: !627, file: !539, line: 214, type: !569)
!629 = !DILocation(line: 214, column: 30, scope: !627)
!630 = !DILocalVariable(name: "v", arg: 2, scope: !627, file: !539, line: 214, type: !41)
!631 = !DILocation(line: 214, column: 43, scope: !627)
!632 = !DILocation(line: 218, column: 32, scope: !627)
!633 = !DILocation(line: 218, column: 44, scope: !627)
!634 = !DILocation(line: 218, column: 47, scope: !627)
!635 = !DILocation(line: 216, column: 5, scope: !627)
!636 = !{i64 653136}
!637 = !DILocation(line: 220, column: 1, scope: !627)
!638 = distinct !DISubprogram(name: "create_threads", scope: !26, file: !26, line: 91, type: !639, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!639 = !DISubroutineType(types: !640)
!640 = !{null, !24, !14, !37, !34}
!641 = !DILocalVariable(name: "threads", arg: 1, scope: !638, file: !26, line: 91, type: !24)
!642 = !DILocation(line: 91, column: 28, scope: !638)
!643 = !DILocalVariable(name: "num_threads", arg: 2, scope: !638, file: !26, line: 91, type: !14)
!644 = !DILocation(line: 91, column: 45, scope: !638)
!645 = !DILocalVariable(name: "fun", arg: 3, scope: !638, file: !26, line: 91, type: !37)
!646 = !DILocation(line: 91, column: 71, scope: !638)
!647 = !DILocalVariable(name: "bind", arg: 4, scope: !638, file: !26, line: 92, type: !34)
!648 = !DILocation(line: 92, column: 24, scope: !638)
!649 = !DILocalVariable(name: "i", scope: !638, file: !26, line: 94, type: !14)
!650 = !DILocation(line: 94, column: 13, scope: !638)
!651 = !DILocation(line: 95, column: 12, scope: !652)
!652 = distinct !DILexicalBlock(scope: !638, file: !26, line: 95, column: 5)
!653 = !DILocation(line: 95, column: 10, scope: !652)
!654 = !DILocation(line: 95, column: 17, scope: !655)
!655 = distinct !DILexicalBlock(scope: !652, file: !26, line: 95, column: 5)
!656 = !DILocation(line: 95, column: 21, scope: !655)
!657 = !DILocation(line: 95, column: 19, scope: !655)
!658 = !DILocation(line: 95, column: 5, scope: !652)
!659 = !DILocation(line: 96, column: 40, scope: !660)
!660 = distinct !DILexicalBlock(scope: !655, file: !26, line: 95, column: 39)
!661 = !DILocation(line: 96, column: 9, scope: !660)
!662 = !DILocation(line: 96, column: 17, scope: !660)
!663 = !DILocation(line: 96, column: 20, scope: !660)
!664 = !DILocation(line: 96, column: 38, scope: !660)
!665 = !DILocation(line: 97, column: 40, scope: !660)
!666 = !DILocation(line: 97, column: 9, scope: !660)
!667 = !DILocation(line: 97, column: 17, scope: !660)
!668 = !DILocation(line: 97, column: 20, scope: !660)
!669 = !DILocation(line: 97, column: 38, scope: !660)
!670 = !DILocation(line: 98, column: 40, scope: !660)
!671 = !DILocation(line: 98, column: 9, scope: !660)
!672 = !DILocation(line: 98, column: 17, scope: !660)
!673 = !DILocation(line: 98, column: 20, scope: !660)
!674 = !DILocation(line: 98, column: 38, scope: !660)
!675 = !DILocation(line: 99, column: 25, scope: !660)
!676 = !DILocation(line: 99, column: 33, scope: !660)
!677 = !DILocation(line: 99, column: 36, scope: !660)
!678 = !DILocation(line: 99, column: 55, scope: !660)
!679 = !DILocation(line: 99, column: 63, scope: !660)
!680 = !DILocation(line: 99, column: 9, scope: !660)
!681 = !DILocation(line: 100, column: 5, scope: !660)
!682 = !DILocation(line: 95, column: 35, scope: !655)
!683 = !DILocation(line: 95, column: 5, scope: !655)
!684 = distinct !{!684, !658, !685, !203}
!685 = !DILocation(line: 100, column: 5, scope: !652)
!686 = !DILocation(line: 101, column: 5, scope: !638)
!687 = !DILocation(line: 102, column: 1, scope: !638)
!688 = distinct !DISubprogram(name: "await_threads", scope: !26, file: !26, line: 105, type: !689, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!689 = !DISubroutineType(types: !690)
!690 = !{null, !24, !14}
!691 = !DILocalVariable(name: "threads", arg: 1, scope: !688, file: !26, line: 105, type: !24)
!692 = !DILocation(line: 105, column: 27, scope: !688)
!693 = !DILocalVariable(name: "num_threads", arg: 2, scope: !688, file: !26, line: 105, type: !14)
!694 = !DILocation(line: 105, column: 44, scope: !688)
!695 = !DILocalVariable(name: "i", scope: !688, file: !26, line: 107, type: !14)
!696 = !DILocation(line: 107, column: 13, scope: !688)
!697 = !DILocation(line: 108, column: 12, scope: !698)
!698 = distinct !DILexicalBlock(scope: !688, file: !26, line: 108, column: 5)
!699 = !DILocation(line: 108, column: 10, scope: !698)
!700 = !DILocation(line: 108, column: 17, scope: !701)
!701 = distinct !DILexicalBlock(scope: !698, file: !26, line: 108, column: 5)
!702 = !DILocation(line: 108, column: 21, scope: !701)
!703 = !DILocation(line: 108, column: 19, scope: !701)
!704 = !DILocation(line: 108, column: 5, scope: !698)
!705 = !DILocation(line: 109, column: 22, scope: !706)
!706 = distinct !DILexicalBlock(scope: !701, file: !26, line: 108, column: 39)
!707 = !DILocation(line: 109, column: 30, scope: !706)
!708 = !DILocation(line: 109, column: 33, scope: !706)
!709 = !DILocation(line: 109, column: 9, scope: !706)
!710 = !DILocation(line: 110, column: 5, scope: !706)
!711 = !DILocation(line: 108, column: 35, scope: !701)
!712 = !DILocation(line: 108, column: 5, scope: !701)
!713 = distinct !{!713, !704, !714, !203}
!714 = !DILocation(line: 110, column: 5, scope: !698)
!715 = !DILocation(line: 111, column: 1, scope: !688)
!716 = distinct !DISubprogram(name: "common_run", scope: !26, file: !26, line: 51, type: !39, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!717 = !DILocalVariable(name: "args", arg: 1, scope: !716, file: !26, line: 51, type: !22)
!718 = !DILocation(line: 51, column: 18, scope: !716)
!719 = !DILocalVariable(name: "run_info", scope: !716, file: !26, line: 53, type: !24)
!720 = !DILocation(line: 53, column: 17, scope: !716)
!721 = !DILocation(line: 53, column: 42, scope: !716)
!722 = !DILocation(line: 55, column: 9, scope: !723)
!723 = distinct !DILexicalBlock(scope: !716, file: !26, line: 55, column: 9)
!724 = !DILocation(line: 55, column: 19, scope: !723)
!725 = !DILocation(line: 55, column: 9, scope: !716)
!726 = !DILocation(line: 56, column: 26, scope: !723)
!727 = !DILocation(line: 56, column: 36, scope: !723)
!728 = !DILocation(line: 56, column: 9, scope: !723)
!729 = !DILocation(line: 58, column: 5, scope: !716)
!730 = distinct !{!730, !729, !731, !203}
!731 = !DILocation(line: 58, column: 25, scope: !716)
!732 = !DILocation(line: 60, column: 12, scope: !716)
!733 = !DILocation(line: 60, column: 22, scope: !716)
!734 = !DILocation(line: 60, column: 38, scope: !716)
!735 = !DILocation(line: 60, column: 48, scope: !716)
!736 = !DILocation(line: 60, column: 30, scope: !716)
!737 = !DILocation(line: 60, column: 5, scope: !716)
!738 = distinct !DISubprogram(name: "set_cpu_affinity", scope: !26, file: !26, line: 69, type: !739, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!739 = !DISubroutineType(types: !740)
!740 = !{null, !14}
!741 = !DILocalVariable(name: "target_cpu", arg: 1, scope: !738, file: !26, line: 69, type: !14)
!742 = !DILocation(line: 69, column: 26, scope: !738)
!743 = !DILocalVariable(name: "number_of_cores", scope: !738, file: !26, line: 72, type: !307)
!744 = !DILocation(line: 72, column: 9, scope: !738)
!745 = !DILocation(line: 72, column: 27, scope: !738)
!746 = !DILocalVariable(name: "set", scope: !738, file: !26, line: 74, type: !747)
!747 = !DIDerivedType(tag: DW_TAG_typedef, name: "cpu_set_t", file: !47, line: 42, baseType: !748)
!748 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !47, line: 39, size: 1024, elements: !749)
!749 = !{!750}
!750 = !DIDerivedType(tag: DW_TAG_member, name: "__bits", scope: !748, file: !47, line: 41, baseType: !751, size: 1024)
!751 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 1024, elements: !752)
!752 = !{!753}
!753 = !DISubrange(count: 16)
!754 = !DILocation(line: 74, column: 15, scope: !738)
!755 = !DILocation(line: 75, column: 5, scope: !738)
!756 = !DILocalVariable(name: "core", scope: !738, file: !26, line: 78, type: !14)
!757 = !DILocation(line: 78, column: 13, scope: !738)
!758 = !DILocation(line: 78, column: 20, scope: !738)
!759 = !DILocation(line: 78, column: 44, scope: !738)
!760 = !DILocation(line: 78, column: 33, scope: !738)
!761 = !DILocation(line: 78, column: 31, scope: !738)
!762 = !DILocalVariable(name: "__cpu", scope: !763, file: !26, line: 80, type: !16)
!763 = distinct !DILexicalBlock(scope: !738, file: !26, line: 80, column: 5)
!764 = !DILocation(line: 80, column: 5, scope: !763)
!765 = !DILocation(line: 82, column: 9, scope: !766)
!766 = distinct !DILexicalBlock(scope: !738, file: !26, line: 82, column: 9)
!767 = !DILocation(line: 82, column: 49, scope: !766)
!768 = !DILocation(line: 82, column: 9, scope: !738)
!769 = !DILocation(line: 83, column: 9, scope: !770)
!770 = distinct !DILexicalBlock(scope: !771, file: !26, line: 83, column: 9)
!771 = distinct !DILexicalBlock(scope: !772, file: !26, line: 83, column: 9)
!772 = distinct !DILexicalBlock(scope: !766, file: !26, line: 82, column: 54)
!773 = !DILocation(line: 88, column: 1, scope: !738)
!774 = distinct !DISubprogram(name: "vatomic32_read", scope: !539, file: !539, line: 70, type: !540, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!775 = !DILocalVariable(name: "a", arg: 1, scope: !774, file: !539, line: 70, type: !542)
!776 = !DILocation(line: 70, column: 35, scope: !774)
!777 = !DILocalVariable(name: "val", scope: !774, file: !539, line: 72, type: !41)
!778 = !DILocation(line: 72, column: 15, scope: !774)
!779 = !DILocation(line: 75, column: 32, scope: !774)
!780 = !DILocation(line: 75, column: 35, scope: !774)
!781 = !DILocation(line: 73, column: 5, scope: !774)
!782 = !{i64 648688}
!783 = !DILocation(line: 77, column: 12, scope: !774)
!784 = !DILocation(line: 77, column: 5, scope: !774)
!785 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !539, file: !539, line: 884, type: !589, scopeLine: 885, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!786 = !DILocalVariable(name: "a", arg: 1, scope: !785, file: !539, line: 884, type: !542)
!787 = !DILocation(line: 884, column: 43, scope: !785)
!788 = !DILocalVariable(name: "v", arg: 2, scope: !785, file: !539, line: 884, type: !41)
!789 = !DILocation(line: 884, column: 56, scope: !785)
!790 = !DILocalVariable(name: "val", scope: !785, file: !539, line: 886, type: !41)
!791 = !DILocation(line: 886, column: 15, scope: !785)
!792 = !DILocation(line: 900, column: 21, scope: !785)
!793 = !DILocation(line: 900, column: 33, scope: !785)
!794 = !DILocation(line: 900, column: 36, scope: !785)
!795 = !DILocation(line: 887, column: 5, scope: !785)
!796 = !{i64 671489, i64 671520, i64 671553, i64 671573, i64 671590, i64 671611, i64 671626, i64 671642, i64 671673, i64 671707, i64 671727}
!797 = !DILocation(line: 902, column: 12, scope: !785)
!798 = !DILocation(line: 902, column: 5, scope: !785)
