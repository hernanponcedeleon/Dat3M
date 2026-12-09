; ModuleID = '/opt/libvsync/test/queue/bounded_mpmc_check_full.c'
source_filename = "/opt/libvsync/test/queue/bounded_mpmc_check_full.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.bounded_mpmc_s = type { %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, ptr, i32 }
%struct.vatomic32_s = type { i32 }
%struct.xbo_s = type { i32, i32, i32, i32 }
%struct.run_info_t = type { i32, i32, i8, ptr }
%struct.cpu_set_t = type { [32 x i32] }

@g_val = dso_local global [9000 x i32] zeroinitializer, align 4, !dbg !0
@g_queue = dso_local global %struct.bounded_mpmc_s zeroinitializer, align 4, !dbg !85
@g_buf = dso_local global [9000 x ptr] zeroinitializer, align 4, !dbg !80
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

; Function Attrs: noinline nounwind optnone
define dso_local ptr @writer(ptr noundef %0) #0 !dbg !152 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !154, !DIExpression(), !155)
    #dbg_declare(ptr %3, !156, !DIExpression(), !157)
  %7 = load ptr, ptr %2, align 4, !dbg !158
  %8 = ptrtoint ptr %7 to i32, !dbg !159
  store i32 %8, ptr %3, align 4, !dbg !157
    #dbg_declare(ptr %4, !160, !DIExpression(), !169)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !170
    #dbg_declare(ptr %5, !171, !DIExpression(), !173)
  store i32 0, ptr %5, align 4, !dbg !173
  br label %9, !dbg !174

9:                                                ; preds = %31, %1
  %10 = load i32, ptr %5, align 4, !dbg !175
  %11 = icmp ult i32 %10, 1500, !dbg !177
  br i1 %11, label %12, label %34, !dbg !178

12:                                               ; preds = %9
    #dbg_declare(ptr %6, !179, !DIExpression(), !181)
  %13 = load i32, ptr %3, align 4, !dbg !182
  %14 = mul i32 %13, 1500, !dbg !183
  %15 = load i32, ptr %5, align 4, !dbg !184
  %16 = add i32 %14, %15, !dbg !185
  store i32 %16, ptr %6, align 4, !dbg !181
  %17 = load i32, ptr %3, align 4, !dbg !186
  %18 = mul i32 %17, 10, !dbg !187
  %19 = load i32, ptr %5, align 4, !dbg !188
  %20 = add i32 %18, %19, !dbg !189
  %21 = add i32 %20, 1, !dbg !190
  %22 = load i32, ptr %6, align 4, !dbg !191
  %23 = getelementptr inbounds [9000 x i32], ptr @g_val, i32 0, i32 %22, !dbg !192
  store i32 %21, ptr %23, align 4, !dbg !193
  br label %24, !dbg !194

24:                                               ; preds = %29, %12
  %25 = load i32, ptr %6, align 4, !dbg !195
  %26 = getelementptr inbounds [9000 x i32], ptr @g_val, i32 0, i32 %25, !dbg !196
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
  %32 = load i32, ptr %5, align 4, !dbg !206
  %33 = add i32 %32, 1, !dbg !206
  store i32 %33, ptr %5, align 4, !dbg !206
  br label %9, !dbg !207, !llvm.loop !208

34:                                               ; preds = %9
  ret ptr null, !dbg !210
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_init(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 !dbg !211 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !215, !DIExpression(), !216)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !217, !DIExpression(), !218)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !219, !DIExpression(), !220)
  store i32 %3, ptr %8, align 4
    #dbg_declare(ptr %8, !221, !DIExpression(), !222)
  %9 = load i32, ptr %6, align 4, !dbg !223
  %10 = load ptr, ptr %5, align 4, !dbg !224
  %11 = getelementptr inbounds %struct.xbo_s, ptr %10, i32 0, i32 3, !dbg !225
  store i32 %9, ptr %11, align 4, !dbg !226
  %12 = load ptr, ptr %5, align 4, !dbg !227
  %13 = getelementptr inbounds %struct.xbo_s, ptr %12, i32 0, i32 0, !dbg !228
  store i32 %9, ptr %13, align 4, !dbg !229
  %14 = load i32, ptr %7, align 4, !dbg !230
  %15 = load ptr, ptr %5, align 4, !dbg !231
  %16 = getelementptr inbounds %struct.xbo_s, ptr %15, i32 0, i32 1, !dbg !232
  store i32 %14, ptr %16, align 4, !dbg !233
  %17 = load i32, ptr %8, align 4, !dbg !234
  %18 = load ptr, ptr %5, align 4, !dbg !235
  %19 = getelementptr inbounds %struct.xbo_s, ptr %18, i32 0, i32 2, !dbg !236
  store i32 %17, ptr %19, align 4, !dbg !237
  ret void, !dbg !238
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_enq(ptr noundef %0, ptr noundef %1) #0 !dbg !239 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !244, !DIExpression(), !245)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !246, !DIExpression(), !247)
    #dbg_declare(ptr %6, !248, !DIExpression(), !249)
    #dbg_declare(ptr %7, !250, !DIExpression(), !251)
  %8 = load ptr, ptr %4, align 4, !dbg !252
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 0, !dbg !253
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !254
  store i32 %10, ptr %6, align 4, !dbg !255
  %11 = load i32, ptr %6, align 4, !dbg !256
  %12 = load ptr, ptr %4, align 4, !dbg !258
  %13 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %12, i32 0, i32 3, !dbg !259
  %14 = call i32 @vatomic32_read_rlx(ptr noundef %13), !dbg !260
  %15 = sub i32 %11, %14, !dbg !261
  %16 = load ptr, ptr %4, align 4, !dbg !262
  %17 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %16, i32 0, i32 5, !dbg !263
  %18 = load i32, ptr %17, align 4, !dbg !263
  %19 = icmp eq i32 %15, %18, !dbg !264
  br i1 %19, label %20, label %21, !dbg !265

20:                                               ; preds = %2
  store i32 1, ptr %3, align 4, !dbg !266
  br label %50, !dbg !266

21:                                               ; preds = %2
  %22 = load i32, ptr %6, align 4, !dbg !268
  %23 = add i32 %22, 1, !dbg !269
  store i32 %23, ptr %7, align 4, !dbg !270
  %24 = load ptr, ptr %4, align 4, !dbg !271
  %25 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %24, i32 0, i32 0, !dbg !273
  %26 = load i32, ptr %6, align 4, !dbg !274
  %27 = load i32, ptr %7, align 4, !dbg !275
  %28 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %25, i32 noundef %26, i32 noundef %27), !dbg !276
  %29 = load i32, ptr %6, align 4, !dbg !277
  %30 = icmp ne i32 %28, %29, !dbg !278
  br i1 %30, label %31, label %32, !dbg !279

31:                                               ; preds = %21
  store i32 3, ptr %3, align 4, !dbg !280
  br label %50, !dbg !280

32:                                               ; preds = %21
  %33 = load ptr, ptr %5, align 4, !dbg !282
  %34 = load ptr, ptr %4, align 4, !dbg !283
  %35 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %34, i32 0, i32 4, !dbg !284
  %36 = load ptr, ptr %35, align 4, !dbg !284
  %37 = load i32, ptr %6, align 4, !dbg !285
  %38 = load ptr, ptr %4, align 4, !dbg !286
  %39 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %38, i32 0, i32 5, !dbg !287
  %40 = load i32, ptr %39, align 4, !dbg !287
  %41 = urem i32 %37, %40, !dbg !288
  %42 = getelementptr inbounds ptr, ptr %36, i32 %41, !dbg !283
  store ptr %33, ptr %42, align 4, !dbg !289
  %43 = load ptr, ptr %4, align 4, !dbg !290
  %44 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %43, i32 0, i32 1, !dbg !291
  %45 = load i32, ptr %6, align 4, !dbg !292
  %46 = call i32 @vatomic32_await_eq_acq(ptr noundef %44, i32 noundef %45), !dbg !293
  %47 = load ptr, ptr %4, align 4, !dbg !294
  %48 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %47, i32 0, i32 1, !dbg !295
  %49 = load i32, ptr %7, align 4, !dbg !296
  call void @vatomic32_write_rel(ptr noundef %48, i32 noundef %49), !dbg !297
  store i32 0, ptr %3, align 4, !dbg !298
  br label %50, !dbg !298

50:                                               ; preds = %32, %31, %20
  %51 = load i32, ptr %3, align 4, !dbg !299
  ret i32 %51, !dbg !299
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_backoff(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !300 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !308, !DIExpression(), !309)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !310, !DIExpression(), !311)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !312, !DIExpression(), !313)
    #dbg_declare(ptr %7, !314, !DIExpression(), !316)
  store i32 0, ptr %7, align 4, !dbg !316
  br label %8, !dbg !317

8:                                                ; preds = %17, %3
  %9 = load i32, ptr %7, align 4, !dbg !318
  %10 = load ptr, ptr %4, align 4, !dbg !320
  %11 = getelementptr inbounds %struct.xbo_s, ptr %10, i32 0, i32 1, !dbg !321
  %12 = load i32, ptr %11, align 4, !dbg !321
  %13 = icmp ult i32 %9, %12, !dbg !322
  br i1 %13, label %14, label %20, !dbg !323

14:                                               ; preds = %8
  %15 = load ptr, ptr %5, align 4, !dbg !324
  %16 = call i32 %15(), !dbg !324
  br label %17, !dbg !326

17:                                               ; preds = %14
  %18 = load i32, ptr %7, align 4, !dbg !327
  %19 = add i32 %18, 1, !dbg !327
  store i32 %19, ptr %7, align 4, !dbg !327
  br label %8, !dbg !328, !llvm.loop !329

20:                                               ; preds = %8
  %21 = load ptr, ptr %4, align 4, !dbg !331
  %22 = getelementptr inbounds %struct.xbo_s, ptr %21, i32 0, i32 3, !dbg !332
  %23 = load i32, ptr %22, align 4, !dbg !332
  %24 = icmp eq i32 %23, 0, !dbg !333
  br i1 %24, label %25, label %26, !dbg !331

25:                                               ; preds = %20
  br label %34, !dbg !331

26:                                               ; preds = %20
  %27 = load ptr, ptr %4, align 4, !dbg !334
  %28 = getelementptr inbounds %struct.xbo_s, ptr %27, i32 0, i32 3, !dbg !335
  %29 = load i32, ptr %28, align 4, !dbg !335
  %30 = load ptr, ptr %4, align 4, !dbg !336
  %31 = getelementptr inbounds %struct.xbo_s, ptr %30, i32 0, i32 2, !dbg !337
  %32 = load i32, ptr %31, align 4, !dbg !337
  %33 = mul i32 %29, %32, !dbg !338
  br label %34, !dbg !331

34:                                               ; preds = %26, %25
  %35 = phi i32 [ 1, %25 ], [ %33, %26 ], !dbg !331
  %36 = load ptr, ptr %4, align 4, !dbg !339
  %37 = getelementptr inbounds %struct.xbo_s, ptr %36, i32 0, i32 3, !dbg !340
  store i32 %35, ptr %37, align 4, !dbg !341
  %38 = load ptr, ptr %4, align 4, !dbg !342
  %39 = getelementptr inbounds %struct.xbo_s, ptr %38, i32 0, i32 3, !dbg !344
  %40 = load i32, ptr %39, align 4, !dbg !344
  %41 = load ptr, ptr %4, align 4, !dbg !345
  %42 = getelementptr inbounds %struct.xbo_s, ptr %41, i32 0, i32 1, !dbg !346
  %43 = load i32, ptr %42, align 4, !dbg !346
  %44 = icmp ugt i32 %40, %43, !dbg !347
  br i1 %44, label %45, label %53, !dbg !348

45:                                               ; preds = %34
  %46 = load ptr, ptr %4, align 4, !dbg !349
  %47 = getelementptr inbounds %struct.xbo_s, ptr %46, i32 0, i32 1, !dbg !351
  %48 = load i32, ptr %47, align 4, !dbg !351
  %49 = load ptr, ptr %4, align 4, !dbg !352
  %50 = getelementptr inbounds %struct.xbo_s, ptr %49, i32 0, i32 3, !dbg !353
  store i32 %48, ptr %50, align 4, !dbg !354
  %51 = load ptr, ptr %6, align 4, !dbg !355
  %52 = call i32 %51(), !dbg !355
  br label %53, !dbg !356

53:                                               ; preds = %45, %34
  ret void, !dbg !357
}

; Function Attrs: noinline nounwind optnone
define internal i32 @xbo_nop() #0 !dbg !358 {
  %1 = alloca i32, align 4
    #dbg_declare(ptr %1, !359, !DIExpression(), !361)
  store volatile i32 0, ptr %1, align 4, !dbg !361
  %2 = load volatile i32, ptr %1, align 4, !dbg !362
  ret i32 %2, !dbg !363
}

; Function Attrs: nounwind
declare i32 @sched_yield() #1

; Function Attrs: noinline nounwind optnone
define internal void @xbo_reset(ptr noundef %0) #0 !dbg !364 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !367, !DIExpression(), !368)
  %3 = load ptr, ptr %2, align 4, !dbg !369
  %4 = getelementptr inbounds %struct.xbo_s, ptr %3, i32 0, i32 0, !dbg !370
  %5 = load i32, ptr %4, align 4, !dbg !370
  %6 = load ptr, ptr %2, align 4, !dbg !371
  %7 = getelementptr inbounds %struct.xbo_s, ptr %6, i32 0, i32 3, !dbg !372
  store i32 %5, ptr %7, align 4, !dbg !373
  ret void, !dbg !374
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !375 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !376, !DIExpression(), !377)
  store i32 0, ptr %2, align 4, !dbg !377
  call void @bounded_mpmc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 9000), !dbg !378
  call void @launch_threads(i32 noundef 6, ptr noundef @writer), !dbg !379
    #dbg_declare(ptr %3, !380, !DIExpression(), !381)
  store ptr null, ptr %3, align 4, !dbg !381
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
  %11 = load ptr, ptr %3, align 4, !dbg !390
  %12 = load i32, ptr %11, align 4, !dbg !391
  store i32 %12, ptr %4, align 4, !dbg !389
  %13 = load i32, ptr %4, align 4, !dbg !392
  %14 = urem i32 %13, 10, !dbg !392
  %15 = icmp eq i32 %14, 1, !dbg !392
  br i1 %15, label %16, label %17, !dbg !395

16:                                               ; preds = %10
  br label %18, !dbg !395

17:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 79, ptr noundef @__PRETTY_FUNCTION__.main) #6, !dbg !392
  unreachable, !dbg !392

18:                                               ; preds = %16
  %19 = load i32, ptr %4, align 4, !dbg !396
  %20 = icmp ule i32 %19, 61, !dbg !396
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
  %40 = load i32, ptr %4, align 4, !dbg !417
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

; Function Attrs: noinline nounwind optnone
define internal void @bounded_mpmc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !422 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !425, !DIExpression(), !426)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !427, !DIExpression(), !428)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !429, !DIExpression(), !430)
  %7 = load ptr, ptr %5, align 4, !dbg !431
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
  %19 = load ptr, ptr %5, align 4, !dbg !439
  %20 = load ptr, ptr %4, align 4, !dbg !440
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 4, !dbg !441
  store ptr %19, ptr %21, align 4, !dbg !442
  %22 = load i32, ptr %6, align 4, !dbg !443
  %23 = load ptr, ptr %4, align 4, !dbg !444
  %24 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %23, i32 0, i32 5, !dbg !445
  store i32 %22, ptr %24, align 4, !dbg !446
  %25 = load ptr, ptr %4, align 4, !dbg !447
  %26 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %25, i32 0, i32 2, !dbg !448
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !449
  %27 = load ptr, ptr %4, align 4, !dbg !450
  %28 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %27, i32 0, i32 3, !dbg !451
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !452
  %29 = load ptr, ptr %4, align 4, !dbg !453
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 0, !dbg !454
  call void @vatomic32_init(ptr noundef %30, i32 noundef 0), !dbg !455
  %31 = load ptr, ptr %4, align 4, !dbg !456
  %32 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %31, i32 0, i32 1, !dbg !457
  call void @vatomic32_init(ptr noundef %32, i32 noundef 0), !dbg !458
  ret void, !dbg !459
}

; Function Attrs: noinline nounwind optnone
define internal void @launch_threads(i32 noundef %0, ptr noundef %1) #0 !dbg !460 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store i32 %0, ptr %3, align 4
    #dbg_declare(ptr %3, !463, !DIExpression(), !464)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !465, !DIExpression(), !466)
    #dbg_declare(ptr %5, !467, !DIExpression(), !468)
  %6 = load i32, ptr %3, align 4, !dbg !469
  %7 = mul i32 16, %6, !dbg !470
  %8 = call noalias ptr @malloc(i32 noundef %7) #7, !dbg !471
  store ptr %8, ptr %5, align 4, !dbg !468
  %9 = load ptr, ptr %5, align 4, !dbg !472
  %10 = load i32, ptr %3, align 4, !dbg !473
  %11 = load ptr, ptr %4, align 4, !dbg !474
  call void @create_threads(ptr noundef %9, i32 noundef %10, ptr noundef %11, i1 noundef zeroext true), !dbg !475
  %12 = load ptr, ptr %5, align 4, !dbg !476
  %13 = load i32, ptr %3, align 4, !dbg !477
  call void @await_threads(ptr noundef %12, i32 noundef %13), !dbg !478
  %14 = load ptr, ptr %5, align 4, !dbg !479
  call void @free(ptr noundef %14) #8, !dbg !480
  ret void, !dbg !481
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_deq(ptr noundef %0, ptr noundef %1) #0 !dbg !482 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !485, !DIExpression(), !486)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !487, !DIExpression(), !488)
    #dbg_declare(ptr %6, !489, !DIExpression(), !490)
    #dbg_declare(ptr %7, !491, !DIExpression(), !492)
  %8 = load ptr, ptr %4, align 4, !dbg !493
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 2, !dbg !494
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !495
  store i32 %10, ptr %6, align 4, !dbg !496
  %11 = load i32, ptr %6, align 4, !dbg !497
  %12 = add i32 %11, 1, !dbg !498
  store i32 %12, ptr %7, align 4, !dbg !499
  %13 = load i32, ptr %6, align 4, !dbg !500
  %14 = load ptr, ptr %4, align 4, !dbg !502
  %15 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %14, i32 0, i32 1, !dbg !503
  %16 = call i32 @vatomic32_read_acq(ptr noundef %15), !dbg !504
  %17 = icmp eq i32 %13, %16, !dbg !505
  br i1 %17, label %18, label %19, !dbg !506

18:                                               ; preds = %2
  store i32 2, ptr %3, align 4, !dbg !507
  br label %47, !dbg !507

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 4, !dbg !509
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 2, !dbg !511
  %22 = load i32, ptr %6, align 4, !dbg !512
  %23 = load i32, ptr %7, align 4, !dbg !513
  %24 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %21, i32 noundef %22, i32 noundef %23), !dbg !514
  %25 = load i32, ptr %6, align 4, !dbg !515
  %26 = icmp ne i32 %24, %25, !dbg !516
  br i1 %26, label %27, label %28, !dbg !517

27:                                               ; preds = %19
  store i32 3, ptr %3, align 4, !dbg !518
  br label %47, !dbg !518

28:                                               ; preds = %19
  %29 = load ptr, ptr %4, align 4, !dbg !520
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 4, !dbg !521
  %31 = load ptr, ptr %30, align 4, !dbg !521
  %32 = load i32, ptr %6, align 4, !dbg !522
  %33 = load ptr, ptr %4, align 4, !dbg !523
  %34 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %33, i32 0, i32 5, !dbg !524
  %35 = load i32, ptr %34, align 4, !dbg !524
  %36 = urem i32 %32, %35, !dbg !525
  %37 = getelementptr inbounds ptr, ptr %31, i32 %36, !dbg !520
  %38 = load ptr, ptr %37, align 4, !dbg !520
  %39 = load ptr, ptr %5, align 4, !dbg !526
  store ptr %38, ptr %39, align 4, !dbg !527
  %40 = load ptr, ptr %4, align 4, !dbg !528
  %41 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %40, i32 0, i32 3, !dbg !529
  %42 = load i32, ptr %6, align 4, !dbg !530
  %43 = call i32 @vatomic32_await_eq_rlx(ptr noundef %41, i32 noundef %42), !dbg !531
  %44 = load ptr, ptr %4, align 4, !dbg !532
  %45 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %44, i32 0, i32 3, !dbg !533
  %46 = load i32, ptr %7, align 4, !dbg !534
  call void @vatomic32_write_rel(ptr noundef %45, i32 noundef %46), !dbg !535
  store i32 0, ptr %3, align 4, !dbg !536
  br label %47, !dbg !536

47:                                               ; preds = %28, %27, %18
  %48 = load i32, ptr %3, align 4, !dbg !537
  ret i32 %48, !dbg !537
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !538 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !544, !DIExpression(), !545)
    #dbg_declare(ptr %3, !546, !DIExpression(), !547)
  %4 = load ptr, ptr %2, align 4, !dbg !548
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !549
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #8, !dbg !550, !srcloc !551
  store i32 %6, ptr %3, align 4, !dbg !550
  %7 = load i32, ptr %3, align 4, !dbg !552
  ret i32 %7, !dbg !553
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !554 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !555, !DIExpression(), !556)
    #dbg_declare(ptr %3, !557, !DIExpression(), !558)
  %4 = load ptr, ptr %2, align 4, !dbg !559
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !560
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #8, !dbg !561, !srcloc !562
  store i32 %6, ptr %3, align 4, !dbg !561
  %7 = load i32, ptr %3, align 4, !dbg !563
  ret i32 %7, !dbg !564
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rel(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !565 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !569, !DIExpression(), !570)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !571, !DIExpression(), !572)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !573, !DIExpression(), !574)
    #dbg_declare(ptr %7, !575, !DIExpression(), !576)
    #dbg_declare(ptr %8, !577, !DIExpression(), !578)
  %9 = load i32, ptr %6, align 4, !dbg !579
  %10 = load i32, ptr %5, align 4, !dbg !580
  %11 = load ptr, ptr %4, align 4, !dbg !581
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !582
  %13 = call { i32, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #8, !dbg !583, !srcloc !584
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !583
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !583
  store i32 %14, ptr %7, align 4, !dbg !583
  store i32 %15, ptr %8, align 4, !dbg !583
  %16 = load i32, ptr %7, align 4, !dbg !585
  ret i32 %16, !dbg !586
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !587 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !591, !DIExpression(), !592)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !593, !DIExpression(), !594)
    #dbg_declare(ptr %5, !595, !DIExpression(), !596)
  %7 = load i32, ptr %4, align 4, !dbg !597
  store i32 %7, ptr %5, align 4, !dbg !596
    #dbg_declare(ptr %6, !598, !DIExpression(), !599)
  store i32 0, ptr %6, align 4, !dbg !599
  br label %8, !dbg !600

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4, !dbg !600
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !600
  store i32 %10, ptr %6, align 4, !dbg !600
  %11 = load i32, ptr %4, align 4, !dbg !600
  %12 = icmp ne i32 %10, %11, !dbg !600
  br i1 %12, label %13, label %15, !dbg !600

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #8, !dbg !601, !srcloc !603
  %14 = load i32, ptr %6, align 4, !dbg !604
  store i32 %14, ptr %5, align 4, !dbg !605
  br label %8, !dbg !600, !llvm.loop !606

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4, !dbg !608
  ret i32 %16, !dbg !609
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !610 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !613, !DIExpression(), !614)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !615, !DIExpression(), !616)
  %5 = load i32, ptr %4, align 4, !dbg !617
  %6 = load ptr, ptr %3, align 4, !dbg !618
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !619
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #8, !dbg !620, !srcloc !621
  ret void, !dbg !622
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !623 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !624, !DIExpression(), !625)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !626, !DIExpression(), !627)
  %5 = load ptr, ptr %3, align 4, !dbg !628
  %6 = load i32, ptr %4, align 4, !dbg !629
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !630
  ret void, !dbg !631
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !632 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !633, !DIExpression(), !634)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !635, !DIExpression(), !636)
  %5 = load i32, ptr %4, align 4, !dbg !637
  %6 = load ptr, ptr %3, align 4, !dbg !638
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !639
  call void asm sideeffect "dmb ish \0Astr $0, $1\0Admb ish \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #8, !dbg !640, !srcloc !641
  ret void, !dbg !642
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @create_threads(ptr noundef %0, i32 noundef %1, ptr noundef %2, i1 noundef zeroext %3) #0 !dbg !643 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i8, align 1
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !646, !DIExpression(), !647)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !648, !DIExpression(), !649)
  store ptr %2, ptr %7, align 4
    #dbg_declare(ptr %7, !650, !DIExpression(), !651)
  %10 = zext i1 %3 to i8
  store i8 %10, ptr %8, align 1
    #dbg_declare(ptr %8, !652, !DIExpression(), !653)
    #dbg_declare(ptr %9, !654, !DIExpression(), !655)
  store i32 0, ptr %9, align 4, !dbg !655
  store i32 0, ptr %9, align 4, !dbg !656
  br label %11, !dbg !658

11:                                               ; preds = %41, %4
  %12 = load i32, ptr %9, align 4, !dbg !659
  %13 = load i32, ptr %6, align 4, !dbg !661
  %14 = icmp ult i32 %12, %13, !dbg !662
  br i1 %14, label %15, label %44, !dbg !663

15:                                               ; preds = %11
  %16 = load i32, ptr %9, align 4, !dbg !664
  %17 = load ptr, ptr %5, align 4, !dbg !666
  %18 = load i32, ptr %9, align 4, !dbg !667
  %19 = getelementptr inbounds %struct.run_info_t, ptr %17, i32 %18, !dbg !666
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 1, !dbg !668
  store i32 %16, ptr %20, align 4, !dbg !669
  %21 = load ptr, ptr %7, align 4, !dbg !670
  %22 = load ptr, ptr %5, align 4, !dbg !671
  %23 = load i32, ptr %9, align 4, !dbg !672
  %24 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 %23, !dbg !671
  %25 = getelementptr inbounds %struct.run_info_t, ptr %24, i32 0, i32 3, !dbg !673
  store ptr %21, ptr %25, align 4, !dbg !674
  %26 = load i8, ptr %8, align 1, !dbg !675
  %27 = trunc i8 %26 to i1, !dbg !675
  %28 = load ptr, ptr %5, align 4, !dbg !676
  %29 = load i32, ptr %9, align 4, !dbg !677
  %30 = getelementptr inbounds %struct.run_info_t, ptr %28, i32 %29, !dbg !676
  %31 = getelementptr inbounds %struct.run_info_t, ptr %30, i32 0, i32 2, !dbg !678
  %32 = zext i1 %27 to i8, !dbg !679
  store i8 %32, ptr %31, align 4, !dbg !679
  %33 = load ptr, ptr %5, align 4, !dbg !680
  %34 = load i32, ptr %9, align 4, !dbg !681
  %35 = getelementptr inbounds %struct.run_info_t, ptr %33, i32 %34, !dbg !680
  %36 = getelementptr inbounds %struct.run_info_t, ptr %35, i32 0, i32 0, !dbg !682
  %37 = load ptr, ptr %5, align 4, !dbg !683
  %38 = load i32, ptr %9, align 4, !dbg !684
  %39 = getelementptr inbounds %struct.run_info_t, ptr %37, i32 %38, !dbg !683
  %40 = call i32 @pthread_create(ptr noundef %36, ptr noundef null, ptr noundef @common_run, ptr noundef %39) #8, !dbg !685
  br label %41, !dbg !686

41:                                               ; preds = %15
  %42 = load i32, ptr %9, align 4, !dbg !687
  %43 = add i32 %42, 1, !dbg !687
  store i32 %43, ptr %9, align 4, !dbg !687
  br label %11, !dbg !688, !llvm.loop !689

44:                                               ; preds = %11
  call void @vatomic32_write(ptr noundef @g_go, i32 noundef 1), !dbg !691
  ret void, !dbg !692
}

; Function Attrs: noinline nounwind optnone
define internal void @await_threads(ptr noundef %0, i32 noundef %1) #0 !dbg !693 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !696, !DIExpression(), !697)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !698, !DIExpression(), !699)
    #dbg_declare(ptr %5, !700, !DIExpression(), !701)
  store i32 0, ptr %5, align 4, !dbg !701
  store i32 0, ptr %5, align 4, !dbg !702
  br label %6, !dbg !704

6:                                                ; preds = %17, %2
  %7 = load i32, ptr %5, align 4, !dbg !705
  %8 = load i32, ptr %4, align 4, !dbg !707
  %9 = icmp ult i32 %7, %8, !dbg !708
  br i1 %9, label %10, label %20, !dbg !709

10:                                               ; preds = %6
  %11 = load ptr, ptr %3, align 4, !dbg !710
  %12 = load i32, ptr %5, align 4, !dbg !712
  %13 = getelementptr inbounds %struct.run_info_t, ptr %11, i32 %12, !dbg !710
  %14 = getelementptr inbounds %struct.run_info_t, ptr %13, i32 0, i32 0, !dbg !713
  %15 = load i32, ptr %14, align 4, !dbg !713
  %16 = call i32 @pthread_join(i32 noundef %15, ptr noundef null), !dbg !714
  br label %17, !dbg !715

17:                                               ; preds = %10
  %18 = load i32, ptr %5, align 4, !dbg !716
  %19 = add i32 %18, 1, !dbg !716
  store i32 %19, ptr %5, align 4, !dbg !716
  br label %6, !dbg !717, !llvm.loop !718

20:                                               ; preds = %6
  ret void, !dbg !720
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #1

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal ptr @common_run(ptr noundef %0) #0 !dbg !721 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !722, !DIExpression(), !723)
    #dbg_declare(ptr %3, !724, !DIExpression(), !725)
  %4 = load ptr, ptr %2, align 4, !dbg !726
  store ptr %4, ptr %3, align 4, !dbg !725
  %5 = load ptr, ptr %3, align 4, !dbg !727
  %6 = getelementptr inbounds %struct.run_info_t, ptr %5, i32 0, i32 2, !dbg !729
  %7 = load i8, ptr %6, align 4, !dbg !729
  %8 = trunc i8 %7 to i1, !dbg !729
  br i1 %8, label %9, label %13, !dbg !730

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 4, !dbg !731
  %11 = getelementptr inbounds %struct.run_info_t, ptr %10, i32 0, i32 1, !dbg !732
  %12 = load i32, ptr %11, align 4, !dbg !732
  call void @set_cpu_affinity(i32 noundef %12), !dbg !733
  br label %13, !dbg !733

13:                                               ; preds = %9, %1
  br label %14, !dbg !734

14:                                               ; preds = %17, %13
  %15 = call i32 @vatomic32_read(ptr noundef @g_go), !dbg !734
  %16 = icmp eq i32 %15, 0, !dbg !734
  br i1 %16, label %17, label %18, !dbg !734

17:                                               ; preds = %14
  br label %14, !dbg !734, !llvm.loop !735

18:                                               ; preds = %14
  %19 = load ptr, ptr %3, align 4, !dbg !737
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 3, !dbg !738
  %21 = load ptr, ptr %20, align 4, !dbg !738
  %22 = load ptr, ptr %3, align 4, !dbg !739
  %23 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 0, i32 1, !dbg !740
  %24 = load i32, ptr %23, align 4, !dbg !740
  %25 = inttoptr i32 %24 to ptr, !dbg !741
  %26 = call ptr %21(ptr noundef %25), !dbg !737
  ret ptr %26, !dbg !742
}

; Function Attrs: noinline nounwind optnone
define internal void @set_cpu_affinity(i32 noundef %0) #0 !dbg !743 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.cpu_set_t, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !746, !DIExpression(), !747)
    #dbg_declare(ptr %3, !748, !DIExpression(), !749)
  %8 = call i32 @get_nprocs() #8, !dbg !750
  store i32 %8, ptr %3, align 4, !dbg !749
    #dbg_declare(ptr %4, !751, !DIExpression(), !759)
  br label %9, !dbg !760

9:                                                ; preds = %1
  call void @llvm.memset.p0.i32(ptr align 4 %4, i8 0, i32 128, i1 false), !dbg !760
  br label %10, !dbg !760

10:                                               ; preds = %9
    #dbg_declare(ptr %5, !761, !DIExpression(), !762)
  %11 = load i32, ptr %2, align 4, !dbg !763
  %12 = load i32, ptr %3, align 4, !dbg !764
  %13 = urem i32 %11, %12, !dbg !765
  store i32 %13, ptr %5, align 4, !dbg !762
    #dbg_declare(ptr %6, !766, !DIExpression(), !768)
  %14 = load i32, ptr %5, align 4, !dbg !768
  store i32 %14, ptr %6, align 4, !dbg !768
  %15 = load i32, ptr %6, align 4, !dbg !768
  %16 = udiv i32 %15, 8, !dbg !768
  %17 = icmp ult i32 %16, 128, !dbg !768
  br i1 %17, label %18, label %29, !dbg !768

18:                                               ; preds = %10
  %19 = load i32, ptr %6, align 4, !dbg !768
  %20 = urem i32 %19, 32, !dbg !768
  %21 = shl i32 1, %20, !dbg !768
  %22 = getelementptr inbounds %struct.cpu_set_t, ptr %4, i32 0, i32 0, !dbg !768
  %23 = getelementptr inbounds [32 x i32], ptr %22, i32 0, i32 0, !dbg !768
  %24 = load i32, ptr %6, align 4, !dbg !768
  %25 = udiv i32 %24, 32, !dbg !768
  %26 = getelementptr inbounds i32, ptr %23, i32 %25, !dbg !768
  %27 = load i32, ptr %26, align 4, !dbg !768
  %28 = or i32 %27, %21, !dbg !768
  store i32 %28, ptr %26, align 4, !dbg !768
  br label %30, !dbg !768

29:                                               ; preds = %10
  br label %30, !dbg !768

30:                                               ; preds = %29, %18
  %31 = phi i32 [ %28, %18 ], [ 0, %29 ], !dbg !768
  store i32 %31, ptr %7, align 4, !dbg !768
  %32 = load i32, ptr %7, align 4, !dbg !768
  %33 = call i32 @sched_setaffinity(i32 noundef 0, i32 noundef 128, ptr noundef %4) #8, !dbg !769
  %34 = icmp slt i32 %33, 0, !dbg !771
  br i1 %34, label %35, label %36, !dbg !772

35:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.11, i32 noundef 83, ptr noundef @__PRETTY_FUNCTION__.set_cpu_affinity) #6, !dbg !773
  unreachable, !dbg !773

36:                                               ; preds = %30
  ret void, !dbg !777
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read(ptr noundef %0) #0 !dbg !778 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !779, !DIExpression(), !780)
    #dbg_declare(ptr %3, !781, !DIExpression(), !782)
  %4 = load ptr, ptr %2, align 4, !dbg !783
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !784
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #8, !dbg !785, !srcloc !786
  store i32 %6, ptr %3, align 4, !dbg !785
  %7 = load i32, ptr %3, align 4, !dbg !787
  ret i32 %7, !dbg !788
}

; Function Attrs: nounwind
declare i32 @get_nprocs() #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i32(ptr nocapture writeonly, i8, i32, i1 immarg) #4

; Function Attrs: nounwind
declare i32 @sched_setaffinity(i32 noundef, i32 noundef, ptr noundef) #1

declare i32 @pthread_join(i32 noundef, ptr noundef) #5

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !789 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !790, !DIExpression(), !791)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !792, !DIExpression(), !793)
    #dbg_declare(ptr %5, !794, !DIExpression(), !795)
  %7 = load i32, ptr %4, align 4, !dbg !796
  store i32 %7, ptr %5, align 4, !dbg !795
    #dbg_declare(ptr %6, !797, !DIExpression(), !798)
  store i32 0, ptr %6, align 4, !dbg !798
  br label %8, !dbg !799

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4, !dbg !799
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !799
  store i32 %10, ptr %6, align 4, !dbg !799
  %11 = load i32, ptr %4, align 4, !dbg !799
  %12 = icmp ne i32 %10, %11, !dbg !799
  br i1 %12, label %13, label %15, !dbg !799

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #8, !dbg !800, !srcloc !802
  %14 = load i32, ptr %6, align 4, !dbg !803
  store i32 %14, ptr %5, align 4, !dbg !804
  br label %8, !dbg !799, !llvm.loop !805

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4, !dbg !807
  ret i32 %16, !dbg !808
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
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
!13 = !{!14, !18, !21, !22, !23, !41, !46, !48}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 51, baseType: !16)
!15 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !17, line: 18, baseType: !7)
!17 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 45, baseType: !19)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !20, line: 85, baseType: !7)
!20 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "run_info_t", file: !25, line: 46, baseType: !26)
!25 = !DIFile(filename: "libvsync/test/include/test/thread_launcher.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6c0e764b4717a6c250de9f7099604c45")
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !25, line: 41, size: 128, elements: !27)
!27 = !{!28, !32, !33, !36}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !26, file: !25, line: 42, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !30, line: 27, baseType: !31)
!30 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!31 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !26, file: !25, line: 43, baseType: !14, size: 32, offset: 32)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "assign_me_to_core", scope: !26, file: !25, line: 44, baseType: !34, size: 8, offset: 64)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !15, line: 52, baseType: !35)
!35 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "run_fun", scope: !26, file: !25, line: 45, baseType: !37, size: 32, offset: 96)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "thread_fun_t", file: !25, line: 39, baseType: !38)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 32)
!39 = !DISubroutineType(types: !40)
!40 = !{!21, !21}
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 43, baseType: !42)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !43, line: 26, baseType: !44)
!43 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !45, line: 42, baseType: !7)
!45 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "__cpu_mask", file: !47, line: 32, baseType: !31)
!47 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/cpu-set.h", directory: "", checksumkind: CSK_MD5, checksum: "17a7545349332700080c44ecb63c5e96")
!48 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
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
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 288000, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 9000)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !52, line: 40, type: !87, isLocal: false, isDefinition: true)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_mpmc_t", file: !88, line: 40, baseType: !89)
!88 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_mpmc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0ec10f013cd01e09b89287774515690b")
!89 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bounded_mpmc_s", file: !88, line: 31, size: 192, elements: !90)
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
!100 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !89, file: !88, line: 38, baseType: !101, size: 32, offset: 128)
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !89, file: !88, line: 39, baseType: !41, size: 32, offset: 160)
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
!129 = distinct !DIGlobalVariable(scope: null, file: !25, line: 83, type: !130, isLocal: true, isDefinition: true)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 240, elements: !131)
!131 = !{!132}
!132 = !DISubrange(count: 30)
!133 = !DIGlobalVariableExpression(var: !134, expr: !DIExpression())
!134 = distinct !DIGlobalVariable(scope: null, file: !25, line: 83, type: !135, isLocal: true, isDefinition: true)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 400, elements: !136)
!136 = !{!137}
!137 = !DISubrange(count: 50)
!138 = !DIGlobalVariableExpression(var: !139, expr: !DIExpression())
!139 = distinct !DIGlobalVariable(scope: null, file: !25, line: 83, type: !140, isLocal: true, isDefinition: true)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 248, elements: !126)
!141 = !DIGlobalVariableExpression(var: !142, expr: !DIExpression())
!142 = distinct !DIGlobalVariable(name: "g_go", scope: !2, file: !25, line: 33, type: !92, isLocal: true, isDefinition: true)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 288000, elements: !83)
!144 = !{i32 7, !"Dwarf Version", i32 5}
!145 = !{i32 2, !"Debug Info Version", i32 3}
!146 = !{i32 1, !"wchar_size", i32 4}
!147 = !{i32 1, !"min_enum_size", i32 4}
!148 = !{i32 8, !"PIC Level", i32 2}
!149 = !{i32 7, !"PIE Level", i32 2}
!150 = !{i32 7, !"frame-pointer", i32 2}
!151 = !{!"Debian clang version 19.1.7 (3+b1)"}
!152 = distinct !DISubprogram(name: "writer", scope: !52, file: !52, line: 44, type: !39, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !153)
!153 = !{}
!154 = !DILocalVariable(name: "arg", arg: 1, scope: !152, file: !52, line: 44, type: !21)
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
!214 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !161, size: 32)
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
!241 = !{!242, !243, !21}
!242 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_ret_t", file: !6, line: 14, baseType: !5)
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 32)
!244 = !DILocalVariable(name: "q", arg: 1, scope: !239, file: !88, line: 75, type: !243)
!245 = !DILocation(line: 75, column: 34, scope: !239)
!246 = !DILocalVariable(name: "v", arg: 2, scope: !239, file: !88, line: 75, type: !21)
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
!303 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !304, size: 32)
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
!380 = !DILocalVariable(name: "r", scope: !375, file: !52, line: 71, type: !21)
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
!460 = distinct !DISubprogram(name: "launch_threads", scope: !25, file: !25, line: 119, type: !461, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!461 = !DISubroutineType(types: !462)
!462 = !{null, !14, !37}
!463 = !DILocalVariable(name: "thread_count", arg: 1, scope: !460, file: !25, line: 119, type: !14)
!464 = !DILocation(line: 119, column: 24, scope: !460)
!465 = !DILocalVariable(name: "fun", arg: 2, scope: !460, file: !25, line: 119, type: !37)
!466 = !DILocation(line: 119, column: 51, scope: !460)
!467 = !DILocalVariable(name: "threads", scope: !460, file: !25, line: 121, type: !23)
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
!538 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !539, file: !539, line: 93, type: !540, scopeLine: 94, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!539 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!540 = !DISubroutineType(types: !541)
!541 = !{!41, !542}
!542 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !543, size: 32)
!543 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !92)
!544 = !DILocalVariable(name: "a", arg: 1, scope: !538, file: !539, line: 93, type: !542)
!545 = !DILocation(line: 93, column: 39, scope: !538)
!546 = !DILocalVariable(name: "val", scope: !538, file: !539, line: 95, type: !41)
!547 = !DILocation(line: 95, column: 15, scope: !538)
!548 = !DILocation(line: 100, column: 19, scope: !538)
!549 = !DILocation(line: 100, column: 22, scope: !538)
!550 = !DILocation(line: 96, column: 5, scope: !538)
!551 = !{i64 649575, i64 649604}
!552 = !DILocation(line: 102, column: 12, scope: !538)
!553 = !DILocation(line: 102, column: 5, scope: !538)
!554 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !539, file: !539, line: 111, type: !540, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!555 = !DILocalVariable(name: "a", arg: 1, scope: !554, file: !539, line: 111, type: !542)
!556 = !DILocation(line: 111, column: 39, scope: !554)
!557 = !DILocalVariable(name: "val", scope: !554, file: !539, line: 113, type: !41)
!558 = !DILocation(line: 113, column: 15, scope: !554)
!559 = !DILocation(line: 118, column: 19, scope: !554)
!560 = !DILocation(line: 118, column: 22, scope: !554)
!561 = !DILocation(line: 114, column: 5, scope: !554)
!562 = !{i64 650068, i64 650097}
!563 = !DILocation(line: 120, column: 12, scope: !554)
!564 = !DILocation(line: 120, column: 5, scope: !554)
!565 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rel", scope: !539, file: !539, line: 750, type: !566, scopeLine: 751, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!566 = !DISubroutineType(types: !567)
!567 = !{!41, !568, !41, !41}
!568 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 32)
!569 = !DILocalVariable(name: "a", arg: 1, scope: !565, file: !539, line: 750, type: !568)
!570 = !DILocation(line: 750, column: 36, scope: !565)
!571 = !DILocalVariable(name: "e", arg: 2, scope: !565, file: !539, line: 750, type: !41)
!572 = !DILocation(line: 750, column: 49, scope: !565)
!573 = !DILocalVariable(name: "v", arg: 3, scope: !565, file: !539, line: 750, type: !41)
!574 = !DILocation(line: 750, column: 62, scope: !565)
!575 = !DILocalVariable(name: "old", scope: !565, file: !539, line: 752, type: !41)
!576 = !DILocation(line: 752, column: 15, scope: !565)
!577 = !DILocalVariable(name: "tmp", scope: !565, file: !539, line: 753, type: !41)
!578 = !DILocation(line: 753, column: 15, scope: !565)
!579 = !DILocation(line: 766, column: 22, scope: !565)
!580 = !DILocation(line: 766, column: 37, scope: !565)
!581 = !DILocation(line: 766, column: 49, scope: !565)
!582 = !DILocation(line: 766, column: 52, scope: !565)
!583 = !DILocation(line: 754, column: 5, scope: !565)
!584 = !{i64 668152, i64 668174, i64 668189, i64 668221, i64 668254, i64 668273, i64 668313, i64 668341, i64 668360, i64 668375}
!585 = !DILocation(line: 768, column: 12, scope: !565)
!586 = !DILocation(line: 768, column: 5, scope: !565)
!587 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !588, file: !588, line: 4390, type: !589, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!588 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!589 = !DISubroutineType(types: !590)
!590 = !{!41, !542, !41}
!591 = !DILocalVariable(name: "a", arg: 1, scope: !587, file: !588, line: 4390, type: !542)
!592 = !DILocation(line: 4390, column: 43, scope: !587)
!593 = !DILocalVariable(name: "c", arg: 2, scope: !587, file: !588, line: 4390, type: !41)
!594 = !DILocation(line: 4390, column: 56, scope: !587)
!595 = !DILocalVariable(name: "ret", scope: !587, file: !588, line: 4392, type: !41)
!596 = !DILocation(line: 4392, column: 15, scope: !587)
!597 = !DILocation(line: 4392, column: 21, scope: !587)
!598 = !DILocalVariable(name: "o", scope: !587, file: !588, line: 4393, type: !41)
!599 = !DILocation(line: 4393, column: 15, scope: !587)
!600 = !DILocation(line: 4394, column: 5, scope: !587)
!601 = !DILocation(line: 4395, column: 9, scope: !602)
!602 = distinct !DILexicalBlock(scope: !587, file: !588, line: 4394, column: 52)
!603 = !{i64 2148428035}
!604 = !DILocation(line: 4396, column: 15, scope: !602)
!605 = !DILocation(line: 4396, column: 13, scope: !602)
!606 = distinct !{!606, !600, !607, !203}
!607 = !DILocation(line: 4397, column: 5, scope: !587)
!608 = !DILocation(line: 4398, column: 12, scope: !587)
!609 = !DILocation(line: 4398, column: 5, scope: !587)
!610 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !539, file: !539, line: 254, type: !611, scopeLine: 255, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!611 = !DISubroutineType(types: !612)
!612 = !{null, !568, !41}
!613 = !DILocalVariable(name: "a", arg: 1, scope: !610, file: !539, line: 254, type: !568)
!614 = !DILocation(line: 254, column: 34, scope: !610)
!615 = !DILocalVariable(name: "v", arg: 2, scope: !610, file: !539, line: 254, type: !41)
!616 = !DILocation(line: 254, column: 47, scope: !610)
!617 = !DILocation(line: 261, column: 19, scope: !610)
!618 = !DILocation(line: 261, column: 31, scope: !610)
!619 = !DILocation(line: 261, column: 34, scope: !610)
!620 = !DILocation(line: 256, column: 5, scope: !610)
!621 = !{i64 653922, i64 653944, i64 653971}
!622 = !DILocation(line: 263, column: 1, scope: !610)
!623 = distinct !DISubprogram(name: "vatomic32_init", scope: !588, file: !588, line: 4190, type: !611, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!624 = !DILocalVariable(name: "a", arg: 1, scope: !623, file: !588, line: 4190, type: !568)
!625 = !DILocation(line: 4190, column: 29, scope: !623)
!626 = !DILocalVariable(name: "v", arg: 2, scope: !623, file: !588, line: 4190, type: !41)
!627 = !DILocation(line: 4190, column: 42, scope: !623)
!628 = !DILocation(line: 4192, column: 21, scope: !623)
!629 = !DILocation(line: 4192, column: 24, scope: !623)
!630 = !DILocation(line: 4192, column: 5, scope: !623)
!631 = !DILocation(line: 4193, column: 1, scope: !623)
!632 = distinct !DISubprogram(name: "vatomic32_write", scope: !539, file: !539, line: 237, type: !611, scopeLine: 238, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!633 = !DILocalVariable(name: "a", arg: 1, scope: !632, file: !539, line: 237, type: !568)
!634 = !DILocation(line: 237, column: 30, scope: !632)
!635 = !DILocalVariable(name: "v", arg: 2, scope: !632, file: !539, line: 237, type: !41)
!636 = !DILocation(line: 237, column: 43, scope: !632)
!637 = !DILocation(line: 244, column: 19, scope: !632)
!638 = !DILocation(line: 244, column: 31, scope: !632)
!639 = !DILocation(line: 244, column: 34, scope: !632)
!640 = !DILocation(line: 239, column: 5, scope: !632)
!641 = !{i64 653440, i64 653462, i64 653489}
!642 = !DILocation(line: 246, column: 1, scope: !632)
!643 = distinct !DISubprogram(name: "create_threads", scope: !25, file: !25, line: 91, type: !644, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!644 = !DISubroutineType(types: !645)
!645 = !{null, !23, !14, !37, !34}
!646 = !DILocalVariable(name: "threads", arg: 1, scope: !643, file: !25, line: 91, type: !23)
!647 = !DILocation(line: 91, column: 28, scope: !643)
!648 = !DILocalVariable(name: "num_threads", arg: 2, scope: !643, file: !25, line: 91, type: !14)
!649 = !DILocation(line: 91, column: 45, scope: !643)
!650 = !DILocalVariable(name: "fun", arg: 3, scope: !643, file: !25, line: 91, type: !37)
!651 = !DILocation(line: 91, column: 71, scope: !643)
!652 = !DILocalVariable(name: "bind", arg: 4, scope: !643, file: !25, line: 92, type: !34)
!653 = !DILocation(line: 92, column: 24, scope: !643)
!654 = !DILocalVariable(name: "i", scope: !643, file: !25, line: 94, type: !14)
!655 = !DILocation(line: 94, column: 13, scope: !643)
!656 = !DILocation(line: 95, column: 12, scope: !657)
!657 = distinct !DILexicalBlock(scope: !643, file: !25, line: 95, column: 5)
!658 = !DILocation(line: 95, column: 10, scope: !657)
!659 = !DILocation(line: 95, column: 17, scope: !660)
!660 = distinct !DILexicalBlock(scope: !657, file: !25, line: 95, column: 5)
!661 = !DILocation(line: 95, column: 21, scope: !660)
!662 = !DILocation(line: 95, column: 19, scope: !660)
!663 = !DILocation(line: 95, column: 5, scope: !657)
!664 = !DILocation(line: 96, column: 40, scope: !665)
!665 = distinct !DILexicalBlock(scope: !660, file: !25, line: 95, column: 39)
!666 = !DILocation(line: 96, column: 9, scope: !665)
!667 = !DILocation(line: 96, column: 17, scope: !665)
!668 = !DILocation(line: 96, column: 20, scope: !665)
!669 = !DILocation(line: 96, column: 38, scope: !665)
!670 = !DILocation(line: 97, column: 40, scope: !665)
!671 = !DILocation(line: 97, column: 9, scope: !665)
!672 = !DILocation(line: 97, column: 17, scope: !665)
!673 = !DILocation(line: 97, column: 20, scope: !665)
!674 = !DILocation(line: 97, column: 38, scope: !665)
!675 = !DILocation(line: 98, column: 40, scope: !665)
!676 = !DILocation(line: 98, column: 9, scope: !665)
!677 = !DILocation(line: 98, column: 17, scope: !665)
!678 = !DILocation(line: 98, column: 20, scope: !665)
!679 = !DILocation(line: 98, column: 38, scope: !665)
!680 = !DILocation(line: 99, column: 25, scope: !665)
!681 = !DILocation(line: 99, column: 33, scope: !665)
!682 = !DILocation(line: 99, column: 36, scope: !665)
!683 = !DILocation(line: 99, column: 55, scope: !665)
!684 = !DILocation(line: 99, column: 63, scope: !665)
!685 = !DILocation(line: 99, column: 9, scope: !665)
!686 = !DILocation(line: 100, column: 5, scope: !665)
!687 = !DILocation(line: 95, column: 35, scope: !660)
!688 = !DILocation(line: 95, column: 5, scope: !660)
!689 = distinct !{!689, !663, !690, !203}
!690 = !DILocation(line: 100, column: 5, scope: !657)
!691 = !DILocation(line: 101, column: 5, scope: !643)
!692 = !DILocation(line: 102, column: 1, scope: !643)
!693 = distinct !DISubprogram(name: "await_threads", scope: !25, file: !25, line: 105, type: !694, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!694 = !DISubroutineType(types: !695)
!695 = !{null, !23, !14}
!696 = !DILocalVariable(name: "threads", arg: 1, scope: !693, file: !25, line: 105, type: !23)
!697 = !DILocation(line: 105, column: 27, scope: !693)
!698 = !DILocalVariable(name: "num_threads", arg: 2, scope: !693, file: !25, line: 105, type: !14)
!699 = !DILocation(line: 105, column: 44, scope: !693)
!700 = !DILocalVariable(name: "i", scope: !693, file: !25, line: 107, type: !14)
!701 = !DILocation(line: 107, column: 13, scope: !693)
!702 = !DILocation(line: 108, column: 12, scope: !703)
!703 = distinct !DILexicalBlock(scope: !693, file: !25, line: 108, column: 5)
!704 = !DILocation(line: 108, column: 10, scope: !703)
!705 = !DILocation(line: 108, column: 17, scope: !706)
!706 = distinct !DILexicalBlock(scope: !703, file: !25, line: 108, column: 5)
!707 = !DILocation(line: 108, column: 21, scope: !706)
!708 = !DILocation(line: 108, column: 19, scope: !706)
!709 = !DILocation(line: 108, column: 5, scope: !703)
!710 = !DILocation(line: 109, column: 22, scope: !711)
!711 = distinct !DILexicalBlock(scope: !706, file: !25, line: 108, column: 39)
!712 = !DILocation(line: 109, column: 30, scope: !711)
!713 = !DILocation(line: 109, column: 33, scope: !711)
!714 = !DILocation(line: 109, column: 9, scope: !711)
!715 = !DILocation(line: 110, column: 5, scope: !711)
!716 = !DILocation(line: 108, column: 35, scope: !706)
!717 = !DILocation(line: 108, column: 5, scope: !706)
!718 = distinct !{!718, !709, !719, !203}
!719 = !DILocation(line: 110, column: 5, scope: !703)
!720 = !DILocation(line: 111, column: 1, scope: !693)
!721 = distinct !DISubprogram(name: "common_run", scope: !25, file: !25, line: 51, type: !39, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!722 = !DILocalVariable(name: "args", arg: 1, scope: !721, file: !25, line: 51, type: !21)
!723 = !DILocation(line: 51, column: 18, scope: !721)
!724 = !DILocalVariable(name: "run_info", scope: !721, file: !25, line: 53, type: !23)
!725 = !DILocation(line: 53, column: 17, scope: !721)
!726 = !DILocation(line: 53, column: 42, scope: !721)
!727 = !DILocation(line: 55, column: 9, scope: !728)
!728 = distinct !DILexicalBlock(scope: !721, file: !25, line: 55, column: 9)
!729 = !DILocation(line: 55, column: 19, scope: !728)
!730 = !DILocation(line: 55, column: 9, scope: !721)
!731 = !DILocation(line: 56, column: 26, scope: !728)
!732 = !DILocation(line: 56, column: 36, scope: !728)
!733 = !DILocation(line: 56, column: 9, scope: !728)
!734 = !DILocation(line: 58, column: 5, scope: !721)
!735 = distinct !{!735, !734, !736, !203}
!736 = !DILocation(line: 58, column: 25, scope: !721)
!737 = !DILocation(line: 60, column: 12, scope: !721)
!738 = !DILocation(line: 60, column: 22, scope: !721)
!739 = !DILocation(line: 60, column: 38, scope: !721)
!740 = !DILocation(line: 60, column: 48, scope: !721)
!741 = !DILocation(line: 60, column: 30, scope: !721)
!742 = !DILocation(line: 60, column: 5, scope: !721)
!743 = distinct !DISubprogram(name: "set_cpu_affinity", scope: !25, file: !25, line: 69, type: !744, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!744 = !DISubroutineType(types: !745)
!745 = !{null, !14}
!746 = !DILocalVariable(name: "target_cpu", arg: 1, scope: !743, file: !25, line: 69, type: !14)
!747 = !DILocation(line: 69, column: 26, scope: !743)
!748 = !DILocalVariable(name: "number_of_cores", scope: !743, file: !25, line: 72, type: !307)
!749 = !DILocation(line: 72, column: 9, scope: !743)
!750 = !DILocation(line: 72, column: 27, scope: !743)
!751 = !DILocalVariable(name: "set", scope: !743, file: !25, line: 74, type: !752)
!752 = !DIDerivedType(tag: DW_TAG_typedef, name: "cpu_set_t", file: !47, line: 42, baseType: !753)
!753 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !47, line: 39, size: 1024, elements: !754)
!754 = !{!755}
!755 = !DIDerivedType(tag: DW_TAG_member, name: "__bits", scope: !753, file: !47, line: 41, baseType: !756, size: 1024)
!756 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 1024, elements: !757)
!757 = !{!758}
!758 = !DISubrange(count: 32)
!759 = !DILocation(line: 74, column: 15, scope: !743)
!760 = !DILocation(line: 75, column: 5, scope: !743)
!761 = !DILocalVariable(name: "core", scope: !743, file: !25, line: 78, type: !14)
!762 = !DILocation(line: 78, column: 13, scope: !743)
!763 = !DILocation(line: 78, column: 20, scope: !743)
!764 = !DILocation(line: 78, column: 44, scope: !743)
!765 = !DILocation(line: 78, column: 31, scope: !743)
!766 = !DILocalVariable(name: "__cpu", scope: !767, file: !25, line: 80, type: !16)
!767 = distinct !DILexicalBlock(scope: !743, file: !25, line: 80, column: 5)
!768 = !DILocation(line: 80, column: 5, scope: !767)
!769 = !DILocation(line: 82, column: 9, scope: !770)
!770 = distinct !DILexicalBlock(scope: !743, file: !25, line: 82, column: 9)
!771 = !DILocation(line: 82, column: 49, scope: !770)
!772 = !DILocation(line: 82, column: 9, scope: !743)
!773 = !DILocation(line: 83, column: 9, scope: !774)
!774 = distinct !DILexicalBlock(scope: !775, file: !25, line: 83, column: 9)
!775 = distinct !DILexicalBlock(scope: !776, file: !25, line: 83, column: 9)
!776 = distinct !DILexicalBlock(scope: !770, file: !25, line: 82, column: 54)
!777 = !DILocation(line: 88, column: 1, scope: !743)
!778 = distinct !DISubprogram(name: "vatomic32_read", scope: !539, file: !539, line: 75, type: !540, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!779 = !DILocalVariable(name: "a", arg: 1, scope: !778, file: !539, line: 75, type: !542)
!780 = !DILocation(line: 75, column: 35, scope: !778)
!781 = !DILocalVariable(name: "val", scope: !778, file: !539, line: 77, type: !41)
!782 = !DILocation(line: 77, column: 15, scope: !778)
!783 = !DILocation(line: 82, column: 19, scope: !778)
!784 = !DILocation(line: 82, column: 22, scope: !778)
!785 = !DILocation(line: 78, column: 5, scope: !778)
!786 = !{i64 649082, i64 649111}
!787 = !DILocation(line: 84, column: 12, scope: !778)
!788 = !DILocation(line: 84, column: 5, scope: !778)
!789 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !588, file: !588, line: 4407, type: !589, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !153)
!790 = !DILocalVariable(name: "a", arg: 1, scope: !789, file: !588, line: 4407, type: !542)
!791 = !DILocation(line: 4407, column: 43, scope: !789)
!792 = !DILocalVariable(name: "c", arg: 2, scope: !789, file: !588, line: 4407, type: !41)
!793 = !DILocation(line: 4407, column: 56, scope: !789)
!794 = !DILocalVariable(name: "ret", scope: !789, file: !588, line: 4409, type: !41)
!795 = !DILocation(line: 4409, column: 15, scope: !789)
!796 = !DILocation(line: 4409, column: 21, scope: !789)
!797 = !DILocalVariable(name: "o", scope: !789, file: !588, line: 4410, type: !41)
!798 = !DILocation(line: 4410, column: 15, scope: !789)
!799 = !DILocation(line: 4411, column: 5, scope: !789)
!800 = !DILocation(line: 4412, column: 9, scope: !801)
!801 = distinct !DILexicalBlock(scope: !789, file: !588, line: 4411, column: 52)
!802 = !{i64 2148428120}
!803 = !DILocation(line: 4413, column: 15, scope: !801)
!804 = !DILocation(line: 4413, column: 13, scope: !801)
!805 = distinct !{!805, !799, !806, !203}
!806 = !DILocation(line: 4414, column: 5, scope: !789)
!807 = !DILocation(line: 4415, column: 12, scope: !789)
!808 = !DILocation(line: 4415, column: 5, scope: !789)
