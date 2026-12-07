; ModuleID = '/opt/libvsync/test/queue/bounded_mpmc_check_empty.c'
source_filename = "/opt/libvsync/test/queue/bounded_mpmc_check_empty.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.bounded_mpmc_s = type { %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, ptr, i32 }
%struct.vatomic32_s = type { i32 }
%struct.xbo_s = type { i32, i32, i32, i32 }

@g_val = dso_local global [4 x i32] zeroinitializer, align 4, !dbg !0
@g_queue = dso_local global %struct.bounded_mpmc_s zeroinitializer, align 4, !dbg !77
@g_cs_x = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !98
@.str = private unnamed_addr constant [14 x i8] c"idx < (2 * 2)\00", align 1, !dbg !29
@.str.1 = private unnamed_addr constant [52 x i8] c"/opt/libvsync/test/queue/bounded_mpmc_check_empty.c\00", align 1, !dbg !36
@__PRETTY_FUNCTION__.reader = private unnamed_addr constant [21 x i8] c"void *reader(void *)\00", align 1, !dbg !41
@g_ret = dso_local global [4 x i32] zeroinitializer, align 4, !dbg !95
@.str.2 = private unnamed_addr constant [16 x i8] c"g_ret[idx] != 0\00", align 1, !dbg !47
@g_buf = dso_local global [4 x ptr] zeroinitializer, align 4, !dbg !72
@.str.3 = private unnamed_addr constant [17 x i8] c"found == (2 * 2)\00", align 1, !dbg !52
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !57
@.str.4 = private unnamed_addr constant [13 x i8] c"x == (2 * 2)\00", align 1, !dbg !62
@.str.5 = private unnamed_addr constant [27 x i8] c"ret == QUEUE_BOUNDED_EMPTY\00", align 1, !dbg !67
@.str.6 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1, !dbg !100
@.str.7 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1, !dbg !103
@.str.8 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_mpmc.h\00", align 1, !dbg !108
@__PRETTY_FUNCTION__.bounded_mpmc_init = private unnamed_addr constant [61 x i8] c"void bounded_mpmc_init(bounded_mpmc_t *, void **, vuint32_t)\00", align 1, !dbg !113
@.str.9 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1, !dbg !118
@.str.10 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1, !dbg !123

; Function Attrs: noinline nounwind optnone
define dso_local i32 @sched_yield() #0 !dbg !136 {
  ret i32 0, !dbg !140
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @writer(ptr noundef %0) #0 !dbg !141 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !145, !DIExpression(), !146)
    #dbg_declare(ptr %3, !147, !DIExpression(), !148)
  %7 = load ptr, ptr %2, align 4, !dbg !149
  %8 = ptrtoint ptr %7 to i32, !dbg !150
  store i32 %8, ptr %3, align 4, !dbg !148
    #dbg_declare(ptr %4, !151, !DIExpression(), !160)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !161
    #dbg_declare(ptr %5, !162, !DIExpression(), !164)
  store i32 0, ptr %5, align 4, !dbg !164
  br label %9, !dbg !165

9:                                                ; preds = %31, %1
  %10 = load i32, ptr %5, align 4, !dbg !166
  %11 = icmp ult i32 %10, 2, !dbg !168
  br i1 %11, label %12, label %34, !dbg !169

12:                                               ; preds = %9
    #dbg_declare(ptr %6, !170, !DIExpression(), !172)
  %13 = load i32, ptr %3, align 4, !dbg !173
  %14 = mul i32 %13, 2, !dbg !174
  %15 = load i32, ptr %5, align 4, !dbg !175
  %16 = add i32 %14, %15, !dbg !176
  store i32 %16, ptr %6, align 4, !dbg !172
  %17 = load i32, ptr %3, align 4, !dbg !177
  %18 = mul i32 %17, 10, !dbg !178
  %19 = load i32, ptr %5, align 4, !dbg !179
  %20 = add i32 %18, %19, !dbg !180
  %21 = add i32 %20, 1, !dbg !181
  %22 = load i32, ptr %6, align 4, !dbg !182
  %23 = getelementptr inbounds [4 x i32], ptr @g_val, i32 0, i32 %22, !dbg !183
  store i32 %21, ptr %23, align 4, !dbg !184
  br label %24, !dbg !185

24:                                               ; preds = %29, %12
  %25 = load i32, ptr %6, align 4, !dbg !186
  %26 = getelementptr inbounds [4 x i32], ptr @g_val, i32 0, i32 %25, !dbg !187
  %27 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %26), !dbg !188
  %28 = icmp ne i32 %27, 0, !dbg !189
  br i1 %28, label %29, label %30, !dbg !185

29:                                               ; preds = %24
  call void @verification_ignore(), !dbg !190
  br label %24, !dbg !185, !llvm.loop !192

30:                                               ; preds = %24
  call void @xbo_reset(ptr noundef %4), !dbg !195
  br label %31, !dbg !196

31:                                               ; preds = %30
  %32 = load i32, ptr %5, align 4, !dbg !197
  %33 = add i32 %32, 1, !dbg !197
  store i32 %33, ptr %5, align 4, !dbg !197
  br label %9, !dbg !198, !llvm.loop !199

34:                                               ; preds = %9
  ret ptr null, !dbg !201
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_init(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 !dbg !202 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !206, !DIExpression(), !207)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !208, !DIExpression(), !209)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !210, !DIExpression(), !211)
  store i32 %3, ptr %8, align 4
    #dbg_declare(ptr %8, !212, !DIExpression(), !213)
  ret void, !dbg !214
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_enq(ptr noundef %0, ptr noundef %1) #0 !dbg !215 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !220, !DIExpression(), !221)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !222, !DIExpression(), !223)
    #dbg_declare(ptr %6, !224, !DIExpression(), !225)
    #dbg_declare(ptr %7, !226, !DIExpression(), !227)
  %8 = load ptr, ptr %4, align 4, !dbg !228
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 0, !dbg !229
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !230
  store i32 %10, ptr %6, align 4, !dbg !231
  %11 = load i32, ptr %6, align 4, !dbg !232
  %12 = load ptr, ptr %4, align 4, !dbg !234
  %13 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %12, i32 0, i32 3, !dbg !235
  %14 = call i32 @vatomic32_read_rlx(ptr noundef %13), !dbg !236
  %15 = sub i32 %11, %14, !dbg !237
  %16 = load ptr, ptr %4, align 4, !dbg !238
  %17 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %16, i32 0, i32 5, !dbg !239
  %18 = load i32, ptr %17, align 4, !dbg !239
  %19 = icmp eq i32 %15, %18, !dbg !240
  br i1 %19, label %20, label %21, !dbg !241

20:                                               ; preds = %2
  store i32 1, ptr %3, align 4, !dbg !242
  br label %50, !dbg !242

21:                                               ; preds = %2
  %22 = load i32, ptr %6, align 4, !dbg !244
  %23 = add i32 %22, 1, !dbg !245
  store i32 %23, ptr %7, align 4, !dbg !246
  %24 = load ptr, ptr %4, align 4, !dbg !247
  %25 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %24, i32 0, i32 0, !dbg !249
  %26 = load i32, ptr %6, align 4, !dbg !250
  %27 = load i32, ptr %7, align 4, !dbg !251
  %28 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %25, i32 noundef %26, i32 noundef %27), !dbg !252
  %29 = load i32, ptr %6, align 4, !dbg !253
  %30 = icmp ne i32 %28, %29, !dbg !254
  br i1 %30, label %31, label %32, !dbg !255

31:                                               ; preds = %21
  store i32 3, ptr %3, align 4, !dbg !256
  br label %50, !dbg !256

32:                                               ; preds = %21
  %33 = load ptr, ptr %5, align 4, !dbg !258
  %34 = load ptr, ptr %4, align 4, !dbg !259
  %35 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %34, i32 0, i32 4, !dbg !260
  %36 = load ptr, ptr %35, align 4, !dbg !260
  %37 = load i32, ptr %6, align 4, !dbg !261
  %38 = load ptr, ptr %4, align 4, !dbg !262
  %39 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %38, i32 0, i32 5, !dbg !263
  %40 = load i32, ptr %39, align 4, !dbg !263
  %41 = urem i32 %37, %40, !dbg !264
  %42 = getelementptr inbounds ptr, ptr %36, i32 %41, !dbg !259
  store ptr %33, ptr %42, align 4, !dbg !265
  %43 = load ptr, ptr %4, align 4, !dbg !266
  %44 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %43, i32 0, i32 1, !dbg !267
  %45 = load i32, ptr %6, align 4, !dbg !268
  %46 = call i32 @vatomic32_await_eq_acq(ptr noundef %44, i32 noundef %45), !dbg !269
  %47 = load ptr, ptr %4, align 4, !dbg !270
  %48 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %47, i32 0, i32 1, !dbg !271
  %49 = load i32, ptr %7, align 4, !dbg !272
  call void @vatomic32_write_rel(ptr noundef %48, i32 noundef %49), !dbg !273
  store i32 0, ptr %3, align 4, !dbg !274
  br label %50, !dbg !274

50:                                               ; preds = %32, %31, %20
  %51 = load i32, ptr %3, align 4, !dbg !275
  ret i32 %51, !dbg !275
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_ignore() #0 !dbg !276 {
  call void @__VERIFIER_assume(i32 noundef 0), !dbg !280
  ret void, !dbg !281
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_reset(ptr noundef %0) #0 !dbg !282 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !285, !DIExpression(), !286)
  ret void, !dbg !287
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @reader(ptr noundef %0) #0 !dbg !288 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !289, !DIExpression(), !290)
    #dbg_declare(ptr %3, !291, !DIExpression(), !292)
  %7 = load ptr, ptr %2, align 4, !dbg !293
  %8 = ptrtoint ptr %7 to i32, !dbg !294
  store i32 %8, ptr %3, align 4, !dbg !292
  br label %9, !dbg !295

9:                                                ; preds = %1
  br label %10, !dbg !296

10:                                               ; preds = %9
  %11 = load i32, ptr %3, align 4, !dbg !298
  br label %12, !dbg !298

12:                                               ; preds = %10
  br label %13, !dbg !300

13:                                               ; preds = %12
  br label %14, !dbg !298

14:                                               ; preds = %13
  br label %15, !dbg !296

15:                                               ; preds = %14
    #dbg_declare(ptr %4, !302, !DIExpression(), !303)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !304
  br label %16, !dbg !305

16:                                               ; preds = %39, %15
    #dbg_declare(ptr %5, !306, !DIExpression(), !308)
  store ptr null, ptr %5, align 4, !dbg !308
  %17 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %5), !dbg !309
  %18 = icmp eq i32 %17, 0, !dbg !311
  br i1 %18, label %19, label %37, !dbg !312

19:                                               ; preds = %16
    #dbg_declare(ptr %6, !313, !DIExpression(), !315)
  %20 = call i32 @vatomic32_get_inc_rlx(ptr noundef @g_cs_x), !dbg !316
  store i32 %20, ptr %6, align 4, !dbg !315
  %21 = load i32, ptr %6, align 4, !dbg !317
  %22 = icmp ult i32 %21, 4, !dbg !317
  br i1 %22, label %23, label %24, !dbg !320

23:                                               ; preds = %19
  br label %25, !dbg !320

24:                                               ; preds = %19
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 87, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !317
  unreachable, !dbg !317

25:                                               ; preds = %23
  %26 = load ptr, ptr %5, align 4, !dbg !321
  %27 = load i32, ptr %26, align 4, !dbg !322
  %28 = load i32, ptr %6, align 4, !dbg !323
  %29 = getelementptr inbounds [4 x i32], ptr @g_ret, i32 0, i32 %28, !dbg !324
  store i32 %27, ptr %29, align 4, !dbg !325
  %30 = load i32, ptr %6, align 4, !dbg !326
  %31 = getelementptr inbounds [4 x i32], ptr @g_ret, i32 0, i32 %30, !dbg !326
  %32 = load i32, ptr %31, align 4, !dbg !326
  %33 = icmp ne i32 %32, 0, !dbg !326
  br i1 %33, label %34, label %35, !dbg !329

34:                                               ; preds = %25
  br label %36, !dbg !329

35:                                               ; preds = %25
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 89, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !326
  unreachable, !dbg !326

36:                                               ; preds = %34
  br label %38, !dbg !330

37:                                               ; preds = %16
  call void @verification_ignore(), !dbg !331
  br label %38

38:                                               ; preds = %37, %36
  call void @xbo_reset(ptr noundef %4), !dbg !333
  br label %39, !dbg !334

39:                                               ; preds = %38
  %40 = call i32 @vatomic32_read_rlx(ptr noundef @g_cs_x), !dbg !335
  %41 = icmp ne i32 %40, 4, !dbg !336
  br i1 %41, label %16, label %42, !dbg !334, !llvm.loop !337

42:                                               ; preds = %39
  ret ptr null, !dbg !339
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_deq(ptr noundef %0, ptr noundef %1) #0 !dbg !340 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !343, !DIExpression(), !344)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !345, !DIExpression(), !346)
    #dbg_declare(ptr %6, !347, !DIExpression(), !348)
    #dbg_declare(ptr %7, !349, !DIExpression(), !350)
  %8 = load ptr, ptr %4, align 4, !dbg !351
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 2, !dbg !352
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !353
  store i32 %10, ptr %6, align 4, !dbg !354
  %11 = load i32, ptr %6, align 4, !dbg !355
  %12 = add i32 %11, 1, !dbg !356
  store i32 %12, ptr %7, align 4, !dbg !357
  %13 = load i32, ptr %6, align 4, !dbg !358
  %14 = load ptr, ptr %4, align 4, !dbg !360
  %15 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %14, i32 0, i32 1, !dbg !361
  %16 = call i32 @vatomic32_read_acq(ptr noundef %15), !dbg !362
  %17 = icmp eq i32 %13, %16, !dbg !363
  br i1 %17, label %18, label %19, !dbg !364

18:                                               ; preds = %2
  store i32 2, ptr %3, align 4, !dbg !365
  br label %47, !dbg !365

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 4, !dbg !367
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 2, !dbg !369
  %22 = load i32, ptr %6, align 4, !dbg !370
  %23 = load i32, ptr %7, align 4, !dbg !371
  %24 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %21, i32 noundef %22, i32 noundef %23), !dbg !372
  %25 = load i32, ptr %6, align 4, !dbg !373
  %26 = icmp ne i32 %24, %25, !dbg !374
  br i1 %26, label %27, label %28, !dbg !375

27:                                               ; preds = %19
  store i32 3, ptr %3, align 4, !dbg !376
  br label %47, !dbg !376

28:                                               ; preds = %19
  %29 = load ptr, ptr %4, align 4, !dbg !378
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 4, !dbg !379
  %31 = load ptr, ptr %30, align 4, !dbg !379
  %32 = load i32, ptr %6, align 4, !dbg !380
  %33 = load ptr, ptr %4, align 4, !dbg !381
  %34 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %33, i32 0, i32 5, !dbg !382
  %35 = load i32, ptr %34, align 4, !dbg !382
  %36 = urem i32 %32, %35, !dbg !383
  %37 = getelementptr inbounds ptr, ptr %31, i32 %36, !dbg !378
  %38 = load ptr, ptr %37, align 4, !dbg !378
  %39 = load ptr, ptr %5, align 4, !dbg !384
  store ptr %38, ptr %39, align 4, !dbg !385
  %40 = load ptr, ptr %4, align 4, !dbg !386
  %41 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %40, i32 0, i32 3, !dbg !387
  %42 = load i32, ptr %6, align 4, !dbg !388
  %43 = call i32 @vatomic32_await_eq_rlx(ptr noundef %41, i32 noundef %42), !dbg !389
  %44 = load ptr, ptr %4, align 4, !dbg !390
  %45 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %44, i32 0, i32 3, !dbg !391
  %46 = load i32, ptr %7, align 4, !dbg !392
  call void @vatomic32_write_rel(ptr noundef %45, i32 noundef %46), !dbg !393
  store i32 0, ptr %3, align 4, !dbg !394
  br label %47, !dbg !394

47:                                               ; preds = %28, %27, %18
  %48 = load i32, ptr %3, align 4, !dbg !395
  ret i32 %48, !dbg !395
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !396 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !401, !DIExpression(), !402)
  %3 = load ptr, ptr %2, align 4, !dbg !403
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !404
  ret i32 %4, !dbg !405
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !406 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !408, !DIExpression(), !409)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !410, !srcloc !411
    #dbg_declare(ptr %3, !412, !DIExpression(), !413)
  %5 = load ptr, ptr %2, align 4, !dbg !414
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !415
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !416
  store i32 %7, ptr %4, align 4, !dbg !416
  %8 = load i32, ptr %4, align 4, !dbg !416
  store i32 %8, ptr %3, align 4, !dbg !413
  call void asm sideeffect "", "~{memory}"() #5, !dbg !417, !srcloc !418
  %9 = load i32, ptr %3, align 4, !dbg !419
  ret i32 %9, !dbg !420
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !421 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 4
  %11 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @bounded_mpmc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 4), !dbg !422
    #dbg_declare(ptr %2, !423, !DIExpression(), !428)
    #dbg_declare(ptr %3, !429, !DIExpression(), !431)
  store i32 0, ptr %3, align 4, !dbg !431
  br label %12, !dbg !432

12:                                               ; preds = %21, %0
  %13 = load i32, ptr %3, align 4, !dbg !433
  %14 = icmp ult i32 %13, 2, !dbg !435
  br i1 %14, label %15, label %24, !dbg !436

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !437
  %17 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %16, !dbg !439
  %18 = load i32, ptr %3, align 4, !dbg !440
  %19 = inttoptr i32 %18 to ptr, !dbg !441
  %20 = call i32 @pthread_create(ptr noundef %17, ptr noundef null, ptr noundef @writer, ptr noundef %19) #5, !dbg !442
  br label %21, !dbg !443

21:                                               ; preds = %15
  %22 = load i32, ptr %3, align 4, !dbg !444
  %23 = add i32 %22, 1, !dbg !444
  store i32 %23, ptr %3, align 4, !dbg !444
  br label %12, !dbg !445, !llvm.loop !446

24:                                               ; preds = %12
    #dbg_declare(ptr %4, !448, !DIExpression(), !450)
  store i32 0, ptr %4, align 4, !dbg !450
  br label %25, !dbg !451

25:                                               ; preds = %35, %24
  %26 = load i32, ptr %4, align 4, !dbg !452
  %27 = icmp ult i32 %26, 2, !dbg !454
  br i1 %27, label %28, label %38, !dbg !455

28:                                               ; preds = %25
  %29 = load i32, ptr %4, align 4, !dbg !456
  %30 = add i32 2, %29, !dbg !458
  %31 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %30, !dbg !459
  %32 = load i32, ptr %4, align 4, !dbg !460
  %33 = inttoptr i32 %32 to ptr, !dbg !461
  %34 = call i32 @pthread_create(ptr noundef %31, ptr noundef null, ptr noundef @reader, ptr noundef %33) #5, !dbg !462
  br label %35, !dbg !463

35:                                               ; preds = %28
  %36 = load i32, ptr %4, align 4, !dbg !464
  %37 = add i32 %36, 1, !dbg !464
  store i32 %37, ptr %4, align 4, !dbg !464
  br label %25, !dbg !465, !llvm.loop !466

38:                                               ; preds = %25
    #dbg_declare(ptr %5, !468, !DIExpression(), !470)
  store i32 0, ptr %5, align 4, !dbg !470
  br label %39, !dbg !471

39:                                               ; preds = %47, %38
  %40 = load i32, ptr %5, align 4, !dbg !472
  %41 = icmp ult i32 %40, 4, !dbg !474
  br i1 %41, label %42, label %50, !dbg !475

42:                                               ; preds = %39
  %43 = load i32, ptr %5, align 4, !dbg !476
  %44 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %43, !dbg !478
  %45 = load i32, ptr %44, align 4, !dbg !478
  %46 = call i32 @pthread_join(i32 noundef %45, ptr noundef null), !dbg !479
  br label %47, !dbg !480

47:                                               ; preds = %42
  %48 = load i32, ptr %5, align 4, !dbg !481
  %49 = add i32 %48, 1, !dbg !481
  store i32 %49, ptr %5, align 4, !dbg !481
  br label %39, !dbg !482, !llvm.loop !483

50:                                               ; preds = %39
    #dbg_declare(ptr %6, !485, !DIExpression(), !486)
  store i32 0, ptr %6, align 4, !dbg !486
    #dbg_declare(ptr %7, !487, !DIExpression(), !489)
  store i32 0, ptr %7, align 4, !dbg !489
  br label %51, !dbg !490

51:                                               ; preds = %76, %50
  %52 = load i32, ptr %7, align 4, !dbg !491
  %53 = icmp slt i32 %52, 4, !dbg !493
  br i1 %53, label %54, label %79, !dbg !494

54:                                               ; preds = %51
    #dbg_declare(ptr %8, !495, !DIExpression(), !498)
  store i32 0, ptr %8, align 4, !dbg !498
  br label %55, !dbg !499

55:                                               ; preds = %72, %54
  %56 = load i32, ptr %8, align 4, !dbg !500
  %57 = icmp slt i32 %56, 4, !dbg !502
  br i1 %57, label %58, label %75, !dbg !503

58:                                               ; preds = %55
  %59 = load i32, ptr %7, align 4, !dbg !504
  %60 = getelementptr inbounds [4 x i32], ptr @g_val, i32 0, i32 %59, !dbg !507
  %61 = load i32, ptr %60, align 4, !dbg !507
  %62 = load i32, ptr %8, align 4, !dbg !508
  %63 = getelementptr inbounds [4 x i32], ptr @g_ret, i32 0, i32 %62, !dbg !509
  %64 = load i32, ptr %63, align 4, !dbg !509
  %65 = icmp eq i32 %61, %64, !dbg !510
  br i1 %65, label %66, label %71, !dbg !511

66:                                               ; preds = %58
  %67 = load i32, ptr %7, align 4, !dbg !512
  %68 = getelementptr inbounds [4 x i32], ptr @g_val, i32 0, i32 %67, !dbg !514
  store i32 16777215, ptr %68, align 4, !dbg !515
  %69 = load i32, ptr %6, align 4, !dbg !516
  %70 = add nsw i32 %69, 1, !dbg !516
  store i32 %70, ptr %6, align 4, !dbg !516
  br label %75, !dbg !517

71:                                               ; preds = %58
  br label %72, !dbg !518

72:                                               ; preds = %71
  %73 = load i32, ptr %8, align 4, !dbg !519
  %74 = add nsw i32 %73, 1, !dbg !519
  store i32 %74, ptr %8, align 4, !dbg !519
  br label %55, !dbg !520, !llvm.loop !521

75:                                               ; preds = %66, %55
  br label %76, !dbg !523

76:                                               ; preds = %75
  %77 = load i32, ptr %7, align 4, !dbg !524
  %78 = add nsw i32 %77, 1, !dbg !524
  store i32 %78, ptr %7, align 4, !dbg !524
  br label %51, !dbg !525, !llvm.loop !526

79:                                               ; preds = %51
  %80 = load i32, ptr %6, align 4, !dbg !528
  %81 = icmp eq i32 %80, 4, !dbg !528
  br i1 %81, label %82, label %83, !dbg !531

82:                                               ; preds = %79
  br label %84, !dbg !531

83:                                               ; preds = %79
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 129, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !528
  unreachable, !dbg !528

84:                                               ; preds = %82
    #dbg_declare(ptr %9, !532, !DIExpression(), !533)
  %85 = call i32 @vatomic32_read(ptr noundef @g_cs_x), !dbg !534
  store i32 %85, ptr %9, align 4, !dbg !533
  %86 = load i32, ptr %9, align 4, !dbg !535
  %87 = icmp eq i32 %86, 4, !dbg !535
  br i1 %87, label %88, label %89, !dbg !538

88:                                               ; preds = %84
  br label %90, !dbg !538

89:                                               ; preds = %84
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 131, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !535
  unreachable, !dbg !535

90:                                               ; preds = %88
    #dbg_declare(ptr %10, !539, !DIExpression(), !540)
  store ptr null, ptr %10, align 4, !dbg !540
    #dbg_declare(ptr %11, !541, !DIExpression(), !542)
  %91 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %10), !dbg !543
  store i32 %91, ptr %11, align 4, !dbg !542
  %92 = load i32, ptr %11, align 4, !dbg !544
  %93 = icmp eq i32 %92, 2, !dbg !544
  br i1 %93, label %94, label %95, !dbg !547

94:                                               ; preds = %90
  br label %96, !dbg !547

95:                                               ; preds = %90
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.1, i32 noundef 135, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !544
  unreachable, !dbg !544

96:                                               ; preds = %94
  br label %97, !dbg !548

97:                                               ; preds = %96
  br label %98, !dbg !549

98:                                               ; preds = %97
  %99 = load ptr, ptr %10, align 4, !dbg !551
  br label %100, !dbg !551

100:                                              ; preds = %98
  %101 = load i32, ptr %11, align 4, !dbg !553
  br label %102, !dbg !553

102:                                              ; preds = %100
  %103 = load i32, ptr %9, align 4, !dbg !555
  br label %104, !dbg !555

104:                                              ; preds = %102
  br label %105, !dbg !557

105:                                              ; preds = %104
  br label %106, !dbg !555

106:                                              ; preds = %105
  br label %107, !dbg !553

107:                                              ; preds = %106
  br label %108, !dbg !551

108:                                              ; preds = %107
  br label %109, !dbg !549

109:                                              ; preds = %108
  ret i32 0, !dbg !559
}

; Function Attrs: noinline nounwind optnone
define internal void @bounded_mpmc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !560 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !563, !DIExpression(), !564)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !565, !DIExpression(), !566)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !567, !DIExpression(), !568)
  %7 = load ptr, ptr %5, align 4, !dbg !569
  %8 = icmp ne ptr %7, null, !dbg !569
  br i1 %8, label %9, label %11, !dbg !569

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !572

10:                                               ; preds = %9
  br label %12, !dbg !572

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.8, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !569
  unreachable, !dbg !569

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4, !dbg !573
  %14 = icmp ne i32 %13, 0, !dbg !573
  br i1 %14, label %15, label %17, !dbg !573

15:                                               ; preds = %12
  br i1 true, label %16, label %17, !dbg !576

16:                                               ; preds = %15
  br label %18, !dbg !576

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.8, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !573
  unreachable, !dbg !573

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 4, !dbg !577
  %20 = load ptr, ptr %4, align 4, !dbg !578
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 4, !dbg !579
  store ptr %19, ptr %21, align 4, !dbg !580
  %22 = load i32, ptr %6, align 4, !dbg !581
  %23 = load ptr, ptr %4, align 4, !dbg !582
  %24 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %23, i32 0, i32 5, !dbg !583
  store i32 %22, ptr %24, align 4, !dbg !584
  %25 = load ptr, ptr %4, align 4, !dbg !585
  %26 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %25, i32 0, i32 2, !dbg !586
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !587
  %27 = load ptr, ptr %4, align 4, !dbg !588
  %28 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %27, i32 0, i32 3, !dbg !589
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !590
  %29 = load ptr, ptr %4, align 4, !dbg !591
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 0, !dbg !592
  call void @vatomic32_init(ptr noundef %30, i32 noundef 0), !dbg !593
  %31 = load ptr, ptr %4, align 4, !dbg !594
  %32 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %31, i32 0, i32 1, !dbg !595
  call void @vatomic32_init(ptr noundef %32, i32 noundef 0), !dbg !596
  ret void, !dbg !597
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read(ptr noundef %0) #0 !dbg !598 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !599, !DIExpression(), !600)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !601, !srcloc !602
    #dbg_declare(ptr %3, !603, !DIExpression(), !604)
  %5 = load ptr, ptr %2, align 4, !dbg !605
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !606
  %7 = load atomic i32, ptr %6 seq_cst, align 4, !dbg !607
  store i32 %7, ptr %4, align 4, !dbg !607
  %8 = load i32, ptr %4, align 4, !dbg !607
  store i32 %8, ptr %3, align 4, !dbg !604
  call void asm sideeffect "", "~{memory}"() #5, !dbg !608, !srcloc !609
  %9 = load i32, ptr %3, align 4, !dbg !610
  ret i32 %9, !dbg !611
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !612 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !613, !DIExpression(), !614)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !615, !srcloc !616
    #dbg_declare(ptr %3, !617, !DIExpression(), !618)
  %5 = load ptr, ptr %2, align 4, !dbg !619
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !620
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !621
  store i32 %7, ptr %4, align 4, !dbg !621
  %8 = load i32, ptr %4, align 4, !dbg !621
  store i32 %8, ptr %3, align 4, !dbg !618
  call void asm sideeffect "", "~{memory}"() #5, !dbg !622, !srcloc !623
  %9 = load i32, ptr %3, align 4, !dbg !624
  ret i32 %9, !dbg !625
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rel(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !626 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !629, !DIExpression(), !630)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !631, !DIExpression(), !632)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !633, !DIExpression(), !634)
    #dbg_declare(ptr %7, !635, !DIExpression(), !636)
  %10 = load i32, ptr %5, align 4, !dbg !637
  store i32 %10, ptr %7, align 4, !dbg !636
  call void asm sideeffect "", "~{memory}"() #5, !dbg !638, !srcloc !639
  %11 = load ptr, ptr %4, align 4, !dbg !640
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !641
  %13 = load i32, ptr %6, align 4, !dbg !642
  store i32 %13, ptr %8, align 4, !dbg !643
  %14 = load i32, ptr %7, align 4, !dbg !643
  %15 = load i32, ptr %8, align 4, !dbg !643
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !643
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !643
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !643
  br i1 %18, label %20, label %19, !dbg !643

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !643
  br label %20, !dbg !643

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !643
  store i8 %21, ptr %9, align 1, !dbg !643
  %22 = load i8, ptr %9, align 1, !dbg !643
  %23 = trunc i8 %22 to i1, !dbg !643
  call void asm sideeffect "", "~{memory}"() #5, !dbg !644, !srcloc !645
  %24 = load i32, ptr %7, align 4, !dbg !646
  ret i32 %24, !dbg !647
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !648 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !651, !DIExpression(), !652)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !653, !DIExpression(), !654)
    #dbg_declare(ptr %5, !655, !DIExpression(), !656)
  %7 = load i32, ptr %4, align 4, !dbg !657
  store i32 %7, ptr %5, align 4, !dbg !656
    #dbg_declare(ptr %6, !658, !DIExpression(), !659)
  store i32 0, ptr %6, align 4, !dbg !659
  call void @verification_loop_begin(), !dbg !660
  br label %8, !dbg !660

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !662
  %9 = load ptr, ptr %3, align 4, !dbg !662
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !662
  store i32 %10, ptr %6, align 4, !dbg !662
  %11 = load i32, ptr %4, align 4, !dbg !662
  %12 = icmp ne i32 %10, %11, !dbg !662
  br i1 %12, label %13, label %14, !dbg !662

13:                                               ; preds = %8
  br label %15, !dbg !662

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !662
  br label %15, !dbg !662

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !662
  %17 = icmp ne i32 %16, 0, !dbg !660
  br i1 %17, label %18, label %23, !dbg !660

18:                                               ; preds = %15
  br label %19, !dbg !664

19:                                               ; preds = %18
  br label %20, !dbg !666

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !668
  store i32 %21, ptr %5, align 4, !dbg !669
  br label %22, !dbg !670

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !662
  br label %8, !dbg !662, !llvm.loop !671

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !673
  ret i32 %24, !dbg !674
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !675 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !678, !DIExpression(), !679)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !680, !DIExpression(), !681)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !682, !srcloc !683
  %6 = load ptr, ptr %3, align 4, !dbg !684
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !685
  %8 = load i32, ptr %4, align 4, !dbg !686
  store i32 %8, ptr %5, align 4, !dbg !687
  %9 = load i32, ptr %5, align 4, !dbg !687
  store atomic i32 %9, ptr %7 release, align 4, !dbg !687
  call void asm sideeffect "", "~{memory}"() #5, !dbg !688, !srcloc !689
  ret void, !dbg !690
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !691 {
  ret void, !dbg !692
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !693 {
  ret void, !dbg !694
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !695 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !698, !DIExpression(), !699)
  ret void, !dbg !700
}

declare void @__VERIFIER_assume(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !701 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !702, !DIExpression(), !703)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !704, !DIExpression(), !705)
    #dbg_declare(ptr %5, !706, !DIExpression(), !707)
  %7 = load i32, ptr %4, align 4, !dbg !708
  store i32 %7, ptr %5, align 4, !dbg !707
    #dbg_declare(ptr %6, !709, !DIExpression(), !710)
  store i32 0, ptr %6, align 4, !dbg !710
  call void @verification_loop_begin(), !dbg !711
  br label %8, !dbg !711

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !713
  %9 = load ptr, ptr %3, align 4, !dbg !713
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !713
  store i32 %10, ptr %6, align 4, !dbg !713
  %11 = load i32, ptr %4, align 4, !dbg !713
  %12 = icmp ne i32 %10, %11, !dbg !713
  br i1 %12, label %13, label %14, !dbg !713

13:                                               ; preds = %8
  br label %15, !dbg !713

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !713
  br label %15, !dbg !713

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !713
  %17 = icmp ne i32 %16, 0, !dbg !711
  br i1 %17, label %18, label %23, !dbg !711

18:                                               ; preds = %15
  br label %19, !dbg !715

19:                                               ; preds = %18
  br label %20, !dbg !717

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !719
  store i32 %21, ptr %5, align 4, !dbg !720
  br label %22, !dbg !721

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !713
  br label %8, !dbg !713, !llvm.loop !722

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !724
  ret i32 %24, !dbg !725
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !726 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !727, !DIExpression(), !728)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !729, !DIExpression(), !730)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !731, !srcloc !732
    #dbg_declare(ptr %5, !733, !DIExpression(), !734)
  %8 = load ptr, ptr %3, align 4, !dbg !735
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !736
  %10 = load i32, ptr %4, align 4, !dbg !737
  store i32 %10, ptr %6, align 4, !dbg !738
  %11 = load i32, ptr %6, align 4, !dbg !738
  %12 = atomicrmw add ptr %9, i32 %11 monotonic, align 4, !dbg !738
  store i32 %12, ptr %7, align 4, !dbg !738
  %13 = load i32, ptr %7, align 4, !dbg !738
  store i32 %13, ptr %5, align 4, !dbg !734
  call void asm sideeffect "", "~{memory}"() #5, !dbg !739, !srcloc !740
  %14 = load i32, ptr %5, align 4, !dbg !741
  ret i32 %14, !dbg !742
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !743 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !744, !DIExpression(), !745)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !746, !DIExpression(), !747)
  %5 = load ptr, ptr %3, align 4, !dbg !748
  %6 = load i32, ptr %4, align 4, !dbg !749
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !750
  ret void, !dbg !751
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !752 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !753, !DIExpression(), !754)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !755, !DIExpression(), !756)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !757, !srcloc !758
  %6 = load ptr, ptr %3, align 4, !dbg !759
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !760
  %8 = load i32, ptr %4, align 4, !dbg !761
  store i32 %8, ptr %5, align 4, !dbg !762
  %9 = load i32, ptr %5, align 4, !dbg !762
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !762
  call void asm sideeffect "", "~{memory}"() #5, !dbg !763, !srcloc !764
  ret void, !dbg !765
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!128, !129, !130, !131, !132, !133, !134}
!llvm.ident = !{!135}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_val", scope: !2, file: !31, line: 50, type: !97, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !28, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/queue/bounded_mpmc_check_empty.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "45e9082fbec2fe9f7f7aefea77b9b0d1")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 9, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "libvsync/include/vsync/queue/internal/bounded_ret.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7f91f7bb79cf6944507caf74a704b2fe")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "QUEUE_BOUNDED_OK", value: 0)
!10 = !DIEnumerator(name: "QUEUE_BOUNDED_FULL", value: 1)
!11 = !DIEnumerator(name: "QUEUE_BOUNDED_EMPTY", value: 2)
!12 = !DIEnumerator(name: "QUEUE_BOUNDED_AGAIN", value: 3)
!13 = !{!14, !18, !19, !23}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 37, baseType: !16)
!15 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !17, line: 85, baseType: !7)
!17 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 43, baseType: !21)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !22, line: 18, baseType: !7)
!22 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 35, baseType: !24)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !25, line: 26, baseType: !26)
!25 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !27, line: 42, baseType: !7)
!27 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!28 = !{!29, !36, !41, !47, !52, !57, !62, !67, !72, !77, !0, !95, !98, !100, !103, !108, !113, !118, !123}
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !31, line: 87, type: !32, isLocal: true, isDefinition: true)
!31 = !DIFile(filename: "libvsync/test/queue/bounded_mpmc_check_empty.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "45e9082fbec2fe9f7f7aefea77b9b0d1")
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 112, elements: !34)
!33 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!34 = !{!35}
!35 = !DISubrange(count: 14)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !31, line: 87, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 416, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 52)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !31, line: 87, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 168, elements: !45)
!44 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !33)
!45 = !{!46}
!46 = !DISubrange(count: 21)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !31, line: 89, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 128, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 16)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !31, line: 129, type: !54, isLocal: true, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 136, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 17)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !31, line: 129, type: !59, isLocal: true, isDefinition: true)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 120, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 15)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !31, line: 131, type: !64, isLocal: true, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 104, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 13)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(scope: null, file: !31, line: 135, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 216, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 27)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(name: "g_buf", scope: !2, file: !31, line: 47, type: !74, isLocal: false, isDefinition: true)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 128, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 4)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !31, line: 48, type: !79, isLocal: false, isDefinition: true)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_mpmc_t", file: !80, line: 40, baseType: !81)
!80 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_mpmc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0ec10f013cd01e09b89287774515690b")
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bounded_mpmc_s", file: !80, line: 31, size: 192, elements: !82)
!82 = !{!83, !89, !90, !91, !92, !94}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "phead", scope: !81, file: !80, line: 32, baseType: !84, size: 32, align: 32)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !85, line: 35, baseType: !86)
!85 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!86 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !85, line: 33, size: 32, align: 32, elements: !87)
!87 = !{!88}
!88 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !86, file: !85, line: 34, baseType: !23, size: 32)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "ptail", scope: !81, file: !80, line: 33, baseType: !84, size: 32, align: 32, offset: 32)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "chead", scope: !81, file: !80, line: 35, baseType: !84, size: 32, align: 32, offset: 64)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "ctail", scope: !81, file: !80, line: 36, baseType: !84, size: 32, align: 32, offset: 96)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !81, file: !80, line: 38, baseType: !93, size: 32, offset: 128)
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !81, file: !80, line: 39, baseType: !23, size: 32, offset: 160)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(name: "g_ret", scope: !2, file: !31, line: 51, type: !97, isLocal: false, isDefinition: true)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 128, elements: !75)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !31, line: 52, type: !84, isLocal: false, isDefinition: true)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !80, line: 52, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 120, elements: !60)
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(scope: null, file: !80, line: 52, type: !105, isLocal: true, isDefinition: true)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 176, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 22)
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(scope: null, file: !80, line: 52, type: !110, isLocal: true, isDefinition: true)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 392, elements: !111)
!111 = !{!112}
!112 = !DISubrange(count: 49)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(scope: null, file: !80, line: 52, type: !115, isLocal: true, isDefinition: true)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 488, elements: !116)
!116 = !{!117}
!117 = !DISubrange(count: 61)
!118 = !DIGlobalVariableExpression(var: !119, expr: !DIExpression())
!119 = distinct !DIGlobalVariable(scope: null, file: !80, line: 53, type: !120, isLocal: true, isDefinition: true)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 152, elements: !121)
!121 = !{!122}
!122 = !DISubrange(count: 19)
!123 = !DIGlobalVariableExpression(var: !124, expr: !DIExpression())
!124 = distinct !DIGlobalVariable(scope: null, file: !80, line: 53, type: !125, isLocal: true, isDefinition: true)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 248, elements: !126)
!126 = !{!127}
!127 = !DISubrange(count: 31)
!128 = !{i32 7, !"Dwarf Version", i32 5}
!129 = !{i32 2, !"Debug Info Version", i32 3}
!130 = !{i32 1, !"wchar_size", i32 4}
!131 = !{i32 1, !"min_enum_size", i32 4}
!132 = !{i32 8, !"PIC Level", i32 2}
!133 = !{i32 7, !"PIE Level", i32 2}
!134 = !{i32 7, !"frame-pointer", i32 2}
!135 = !{!"Debian clang version 19.1.7 (3+b1)"}
!136 = distinct !DISubprogram(name: "sched_yield", scope: !31, file: !31, line: 24, type: !137, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!137 = !DISubroutineType(types: !138)
!138 = !{!139}
!139 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!140 = !DILocation(line: 26, column: 5, scope: !136)
!141 = distinct !DISubprogram(name: "writer", scope: !31, file: !31, line: 55, type: !142, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!142 = !DISubroutineType(types: !143)
!143 = !{!18, !18}
!144 = !{}
!145 = !DILocalVariable(name: "arg", arg: 1, scope: !141, file: !31, line: 55, type: !18)
!146 = !DILocation(line: 55, column: 14, scope: !141)
!147 = !DILocalVariable(name: "tid", scope: !141, file: !31, line: 57, type: !14)
!148 = !DILocation(line: 57, column: 16, scope: !141)
!149 = !DILocation(line: 57, column: 34, scope: !141)
!150 = !DILocation(line: 57, column: 22, scope: !141)
!151 = !DILocalVariable(name: "xbo", scope: !141, file: !31, line: 59, type: !152)
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "xbo_t", file: !153, line: 49, baseType: !154)
!153 = !DIFile(filename: "libvsync/include/vsync/utils/xbo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "84aa17cfb54b01dfe80c8934c3eb1805")
!154 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "xbo_s", file: !153, line: 45, size: 128, elements: !155)
!155 = !{!156, !157, !158, !159}
!156 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !154, file: !153, line: 46, baseType: !23, size: 32)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !154, file: !153, line: 46, baseType: !23, size: 32, offset: 32)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "factor", scope: !154, file: !153, line: 47, baseType: !23, size: 32, offset: 64)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !154, file: !153, line: 48, baseType: !23, size: 32, offset: 96)
!160 = !DILocation(line: 59, column: 11, scope: !141)
!161 = !DILocation(line: 60, column: 5, scope: !141)
!162 = !DILocalVariable(name: "i", scope: !163, file: !31, line: 62, type: !20)
!163 = distinct !DILexicalBlock(scope: !141, file: !31, line: 62, column: 5)
!164 = !DILocation(line: 62, column: 18, scope: !163)
!165 = !DILocation(line: 62, column: 10, scope: !163)
!166 = !DILocation(line: 62, column: 25, scope: !167)
!167 = distinct !DILexicalBlock(scope: !163, file: !31, line: 62, column: 5)
!168 = !DILocation(line: 62, column: 27, scope: !167)
!169 = !DILocation(line: 62, column: 5, scope: !163)
!170 = !DILocalVariable(name: "idx", scope: !171, file: !31, line: 63, type: !20)
!171 = distinct !DILexicalBlock(scope: !167, file: !31, line: 62, column: 42)
!172 = !DILocation(line: 63, column: 17, scope: !171)
!173 = !DILocation(line: 63, column: 23, scope: !171)
!174 = !DILocation(line: 63, column: 27, scope: !171)
!175 = !DILocation(line: 63, column: 38, scope: !171)
!176 = !DILocation(line: 63, column: 36, scope: !171)
!177 = !DILocation(line: 64, column: 23, scope: !171)
!178 = !DILocation(line: 64, column: 27, scope: !171)
!179 = !DILocation(line: 64, column: 42, scope: !171)
!180 = !DILocation(line: 64, column: 40, scope: !171)
!181 = !DILocation(line: 64, column: 44, scope: !171)
!182 = !DILocation(line: 64, column: 15, scope: !171)
!183 = !DILocation(line: 64, column: 9, scope: !171)
!184 = !DILocation(line: 64, column: 21, scope: !171)
!185 = !DILocation(line: 65, column: 9, scope: !171)
!186 = !DILocation(line: 65, column: 50, scope: !171)
!187 = !DILocation(line: 65, column: 44, scope: !171)
!188 = !DILocation(line: 65, column: 16, scope: !171)
!189 = !DILocation(line: 65, column: 56, scope: !171)
!190 = !DILocation(line: 67, column: 13, scope: !191)
!191 = distinct !DILexicalBlock(scope: !171, file: !31, line: 65, column: 77)
!192 = distinct !{!192, !185, !193, !194}
!193 = !DILocation(line: 68, column: 9, scope: !171)
!194 = !{!"llvm.loop.mustprogress"}
!195 = !DILocation(line: 69, column: 9, scope: !171)
!196 = !DILocation(line: 70, column: 5, scope: !171)
!197 = !DILocation(line: 62, column: 38, scope: !167)
!198 = !DILocation(line: 62, column: 5, scope: !167)
!199 = distinct !{!199, !169, !200, !194}
!200 = !DILocation(line: 70, column: 5, scope: !163)
!201 = !DILocation(line: 71, column: 5, scope: !141)
!202 = distinct !DISubprogram(name: "xbo_init", scope: !153, file: !153, line: 65, type: !203, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!203 = !DISubroutineType(types: !204)
!204 = !{null, !205, !23, !23, !23}
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 32)
!206 = !DILocalVariable(name: "xbo", arg: 1, scope: !202, file: !153, line: 65, type: !205)
!207 = !DILocation(line: 65, column: 17, scope: !202)
!208 = !DILocalVariable(name: "min", arg: 2, scope: !202, file: !153, line: 65, type: !23)
!209 = !DILocation(line: 65, column: 32, scope: !202)
!210 = !DILocalVariable(name: "max", arg: 3, scope: !202, file: !153, line: 65, type: !23)
!211 = !DILocation(line: 65, column: 47, scope: !202)
!212 = !DILocalVariable(name: "factor", arg: 4, scope: !202, file: !153, line: 65, type: !23)
!213 = !DILocation(line: 65, column: 62, scope: !202)
!214 = !DILocation(line: 72, column: 1, scope: !202)
!215 = distinct !DISubprogram(name: "bounded_mpmc_enq", scope: !80, file: !80, line: 75, type: !216, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!216 = !DISubroutineType(types: !217)
!217 = !{!218, !219, !18}
!218 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_ret_t", file: !6, line: 14, baseType: !5)
!219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 32)
!220 = !DILocalVariable(name: "q", arg: 1, scope: !215, file: !80, line: 75, type: !219)
!221 = !DILocation(line: 75, column: 34, scope: !215)
!222 = !DILocalVariable(name: "v", arg: 2, scope: !215, file: !80, line: 75, type: !18)
!223 = !DILocation(line: 75, column: 43, scope: !215)
!224 = !DILocalVariable(name: "curr", scope: !215, file: !80, line: 77, type: !23)
!225 = !DILocation(line: 77, column: 15, scope: !215)
!226 = !DILocalVariable(name: "next", scope: !215, file: !80, line: 77, type: !23)
!227 = !DILocation(line: 77, column: 21, scope: !215)
!228 = !DILocation(line: 80, column: 32, scope: !215)
!229 = !DILocation(line: 80, column: 35, scope: !215)
!230 = !DILocation(line: 80, column: 12, scope: !215)
!231 = !DILocation(line: 80, column: 10, scope: !215)
!232 = !DILocation(line: 81, column: 9, scope: !233)
!233 = distinct !DILexicalBlock(scope: !215, file: !80, line: 81, column: 9)
!234 = !DILocation(line: 81, column: 36, scope: !233)
!235 = !DILocation(line: 81, column: 39, scope: !233)
!236 = !DILocation(line: 81, column: 16, scope: !233)
!237 = !DILocation(line: 81, column: 14, scope: !233)
!238 = !DILocation(line: 81, column: 49, scope: !233)
!239 = !DILocation(line: 81, column: 52, scope: !233)
!240 = !DILocation(line: 81, column: 46, scope: !233)
!241 = !DILocation(line: 81, column: 9, scope: !215)
!242 = !DILocation(line: 82, column: 9, scope: !243)
!243 = distinct !DILexicalBlock(scope: !233, file: !80, line: 81, column: 58)
!244 = !DILocation(line: 84, column: 12, scope: !215)
!245 = !DILocation(line: 84, column: 17, scope: !215)
!246 = !DILocation(line: 84, column: 10, scope: !215)
!247 = !DILocation(line: 85, column: 32, scope: !248)
!248 = distinct !DILexicalBlock(scope: !215, file: !80, line: 85, column: 9)
!249 = !DILocation(line: 85, column: 35, scope: !248)
!250 = !DILocation(line: 85, column: 42, scope: !248)
!251 = !DILocation(line: 85, column: 48, scope: !248)
!252 = !DILocation(line: 85, column: 9, scope: !248)
!253 = !DILocation(line: 85, column: 57, scope: !248)
!254 = !DILocation(line: 85, column: 54, scope: !248)
!255 = !DILocation(line: 85, column: 9, scope: !215)
!256 = !DILocation(line: 86, column: 9, scope: !257)
!257 = distinct !DILexicalBlock(scope: !248, file: !80, line: 85, column: 63)
!258 = !DILocation(line: 89, column: 30, scope: !215)
!259 = !DILocation(line: 89, column: 5, scope: !215)
!260 = !DILocation(line: 89, column: 8, scope: !215)
!261 = !DILocation(line: 89, column: 12, scope: !215)
!262 = !DILocation(line: 89, column: 19, scope: !215)
!263 = !DILocation(line: 89, column: 22, scope: !215)
!264 = !DILocation(line: 89, column: 17, scope: !215)
!265 = !DILocation(line: 89, column: 28, scope: !215)
!266 = !DILocation(line: 92, column: 29, scope: !215)
!267 = !DILocation(line: 92, column: 32, scope: !215)
!268 = !DILocation(line: 92, column: 39, scope: !215)
!269 = !DILocation(line: 92, column: 5, scope: !215)
!270 = !DILocation(line: 93, column: 26, scope: !215)
!271 = !DILocation(line: 93, column: 29, scope: !215)
!272 = !DILocation(line: 93, column: 36, scope: !215)
!273 = !DILocation(line: 93, column: 5, scope: !215)
!274 = !DILocation(line: 95, column: 5, scope: !215)
!275 = !DILocation(line: 96, column: 1, scope: !215)
!276 = distinct !DISubprogram(name: "verification_ignore", scope: !277, file: !277, line: 18, type: !278, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!277 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!278 = !DISubroutineType(types: !279)
!279 = !{null}
!280 = !DILocation(line: 20, column: 5, scope: !276)
!281 = !DILocation(line: 21, column: 1, scope: !276)
!282 = distinct !DISubprogram(name: "xbo_reset", scope: !153, file: !153, line: 106, type: !283, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!283 = !DISubroutineType(types: !284)
!284 = !{null, !205}
!285 = !DILocalVariable(name: "xbo", arg: 1, scope: !282, file: !153, line: 106, type: !205)
!286 = !DILocation(line: 106, column: 18, scope: !282)
!287 = !DILocation(line: 111, column: 1, scope: !282)
!288 = distinct !DISubprogram(name: "reader", scope: !31, file: !31, line: 75, type: !142, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!289 = !DILocalVariable(name: "arg", arg: 1, scope: !288, file: !31, line: 75, type: !18)
!290 = !DILocation(line: 75, column: 14, scope: !288)
!291 = !DILocalVariable(name: "tid", scope: !288, file: !31, line: 77, type: !14)
!292 = !DILocation(line: 77, column: 16, scope: !288)
!293 = !DILocation(line: 77, column: 34, scope: !288)
!294 = !DILocation(line: 77, column: 22, scope: !288)
!295 = !DILocation(line: 78, column: 5, scope: !288)
!296 = !DILocation(line: 78, column: 5, scope: !297)
!297 = distinct !DILexicalBlock(scope: !288, file: !31, line: 78, column: 5)
!298 = !DILocation(line: 78, column: 5, scope: !299)
!299 = distinct !DILexicalBlock(scope: !297, file: !31, line: 78, column: 5)
!300 = !DILocation(line: 78, column: 5, scope: !301)
!301 = distinct !DILexicalBlock(scope: !299, file: !31, line: 78, column: 5)
!302 = !DILocalVariable(name: "xbo", scope: !288, file: !31, line: 80, type: !152)
!303 = !DILocation(line: 80, column: 11, scope: !288)
!304 = !DILocation(line: 81, column: 5, scope: !288)
!305 = !DILocation(line: 83, column: 5, scope: !288)
!306 = !DILocalVariable(name: "r", scope: !307, file: !31, line: 84, type: !18)
!307 = distinct !DILexicalBlock(scope: !288, file: !31, line: 83, column: 8)
!308 = !DILocation(line: 84, column: 15, scope: !307)
!309 = !DILocation(line: 85, column: 13, scope: !310)
!310 = distinct !DILexicalBlock(scope: !307, file: !31, line: 85, column: 13)
!311 = !DILocation(line: 85, column: 44, scope: !310)
!312 = !DILocation(line: 85, column: 13, scope: !307)
!313 = !DILocalVariable(name: "idx", scope: !314, file: !31, line: 86, type: !23)
!314 = distinct !DILexicalBlock(scope: !310, file: !31, line: 85, column: 65)
!315 = !DILocation(line: 86, column: 23, scope: !314)
!316 = !DILocation(line: 86, column: 29, scope: !314)
!317 = !DILocation(line: 87, column: 13, scope: !318)
!318 = distinct !DILexicalBlock(scope: !319, file: !31, line: 87, column: 13)
!319 = distinct !DILexicalBlock(scope: !314, file: !31, line: 87, column: 13)
!320 = !DILocation(line: 87, column: 13, scope: !319)
!321 = !DILocation(line: 88, column: 38, scope: !314)
!322 = !DILocation(line: 88, column: 26, scope: !314)
!323 = !DILocation(line: 88, column: 19, scope: !314)
!324 = !DILocation(line: 88, column: 13, scope: !314)
!325 = !DILocation(line: 88, column: 24, scope: !314)
!326 = !DILocation(line: 89, column: 13, scope: !327)
!327 = distinct !DILexicalBlock(scope: !328, file: !31, line: 89, column: 13)
!328 = distinct !DILexicalBlock(scope: !314, file: !31, line: 89, column: 13)
!329 = !DILocation(line: 89, column: 13, scope: !328)
!330 = !DILocation(line: 90, column: 9, scope: !314)
!331 = !DILocation(line: 92, column: 13, scope: !332)
!332 = distinct !DILexicalBlock(scope: !310, file: !31, line: 90, column: 16)
!333 = !DILocation(line: 94, column: 9, scope: !307)
!334 = !DILocation(line: 95, column: 5, scope: !307)
!335 = !DILocation(line: 95, column: 14, scope: !288)
!336 = !DILocation(line: 95, column: 42, scope: !288)
!337 = distinct !{!337, !305, !338, !194}
!338 = !DILocation(line: 95, column: 57, scope: !288)
!339 = !DILocation(line: 97, column: 5, scope: !288)
!340 = distinct !DISubprogram(name: "bounded_mpmc_deq", scope: !80, file: !80, line: 111, type: !341, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!341 = !DISubroutineType(types: !342)
!342 = !{!218, !219, !93}
!343 = !DILocalVariable(name: "q", arg: 1, scope: !340, file: !80, line: 111, type: !219)
!344 = !DILocation(line: 111, column: 34, scope: !340)
!345 = !DILocalVariable(name: "v", arg: 2, scope: !340, file: !80, line: 111, type: !93)
!346 = !DILocation(line: 111, column: 44, scope: !340)
!347 = !DILocalVariable(name: "curr", scope: !340, file: !80, line: 113, type: !23)
!348 = !DILocation(line: 113, column: 15, scope: !340)
!349 = !DILocalVariable(name: "next", scope: !340, file: !80, line: 113, type: !23)
!350 = !DILocation(line: 113, column: 21, scope: !340)
!351 = !DILocation(line: 116, column: 32, scope: !340)
!352 = !DILocation(line: 116, column: 35, scope: !340)
!353 = !DILocation(line: 116, column: 12, scope: !340)
!354 = !DILocation(line: 116, column: 10, scope: !340)
!355 = !DILocation(line: 117, column: 12, scope: !340)
!356 = !DILocation(line: 117, column: 17, scope: !340)
!357 = !DILocation(line: 117, column: 10, scope: !340)
!358 = !DILocation(line: 118, column: 9, scope: !359)
!359 = distinct !DILexicalBlock(scope: !340, file: !80, line: 118, column: 9)
!360 = !DILocation(line: 118, column: 37, scope: !359)
!361 = !DILocation(line: 118, column: 40, scope: !359)
!362 = !DILocation(line: 118, column: 17, scope: !359)
!363 = !DILocation(line: 118, column: 14, scope: !359)
!364 = !DILocation(line: 118, column: 9, scope: !340)
!365 = !DILocation(line: 119, column: 9, scope: !366)
!366 = distinct !DILexicalBlock(scope: !359, file: !80, line: 118, column: 48)
!367 = !DILocation(line: 121, column: 32, scope: !368)
!368 = distinct !DILexicalBlock(scope: !340, file: !80, line: 121, column: 9)
!369 = !DILocation(line: 121, column: 35, scope: !368)
!370 = !DILocation(line: 121, column: 42, scope: !368)
!371 = !DILocation(line: 121, column: 48, scope: !368)
!372 = !DILocation(line: 121, column: 9, scope: !368)
!373 = !DILocation(line: 121, column: 57, scope: !368)
!374 = !DILocation(line: 121, column: 54, scope: !368)
!375 = !DILocation(line: 121, column: 9, scope: !340)
!376 = !DILocation(line: 122, column: 9, scope: !377)
!377 = distinct !DILexicalBlock(scope: !368, file: !80, line: 121, column: 63)
!378 = !DILocation(line: 125, column: 10, scope: !340)
!379 = !DILocation(line: 125, column: 13, scope: !340)
!380 = !DILocation(line: 125, column: 17, scope: !340)
!381 = !DILocation(line: 125, column: 24, scope: !340)
!382 = !DILocation(line: 125, column: 27, scope: !340)
!383 = !DILocation(line: 125, column: 22, scope: !340)
!384 = !DILocation(line: 125, column: 6, scope: !340)
!385 = !DILocation(line: 125, column: 8, scope: !340)
!386 = !DILocation(line: 128, column: 29, scope: !340)
!387 = !DILocation(line: 128, column: 32, scope: !340)
!388 = !DILocation(line: 128, column: 39, scope: !340)
!389 = !DILocation(line: 128, column: 5, scope: !340)
!390 = !DILocation(line: 129, column: 26, scope: !340)
!391 = !DILocation(line: 129, column: 29, scope: !340)
!392 = !DILocation(line: 129, column: 36, scope: !340)
!393 = !DILocation(line: 129, column: 5, scope: !340)
!394 = !DILocation(line: 131, column: 5, scope: !340)
!395 = !DILocation(line: 132, column: 1, scope: !340)
!396 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !397, file: !397, line: 2517, type: !398, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!397 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!398 = !DISubroutineType(types: !399)
!399 = !{!23, !400}
!400 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 32)
!401 = !DILocalVariable(name: "a", arg: 1, scope: !396, file: !397, line: 2517, type: !400)
!402 = !DILocation(line: 2517, column: 36, scope: !396)
!403 = !DILocation(line: 2519, column: 34, scope: !396)
!404 = !DILocation(line: 2519, column: 12, scope: !396)
!405 = !DILocation(line: 2519, column: 5, scope: !396)
!406 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !407, file: !407, line: 201, type: !398, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!407 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!408 = !DILocalVariable(name: "a", arg: 1, scope: !406, file: !407, line: 201, type: !400)
!409 = !DILocation(line: 201, column: 33, scope: !406)
!410 = !DILocation(line: 203, column: 5, scope: !406)
!411 = !{i64 2148170940}
!412 = !DILocalVariable(name: "tmp", scope: !406, file: !407, line: 204, type: !23)
!413 = !DILocation(line: 204, column: 15, scope: !406)
!414 = !DILocation(line: 205, column: 10, scope: !406)
!415 = !DILocation(line: 205, column: 13, scope: !406)
!416 = !DILocation(line: 204, column: 32, scope: !406)
!417 = !DILocation(line: 206, column: 5, scope: !406)
!418 = !{i64 2148170986}
!419 = !DILocation(line: 207, column: 12, scope: !406)
!420 = !DILocation(line: 207, column: 5, scope: !406)
!421 = distinct !DISubprogram(name: "main", scope: !31, file: !31, line: 101, type: !137, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!422 = !DILocation(line: 103, column: 5, scope: !421)
!423 = !DILocalVariable(name: "t", scope: !421, file: !31, line: 105, type: !424)
!424 = !DICompositeType(tag: DW_TAG_array_type, baseType: !425, size: 128, elements: !75)
!425 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !426, line: 27, baseType: !427)
!426 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!427 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!428 = !DILocation(line: 105, column: 15, scope: !421)
!429 = !DILocalVariable(name: "i", scope: !430, file: !31, line: 107, type: !14)
!430 = distinct !DILexicalBlock(scope: !421, file: !31, line: 107, column: 5)
!431 = !DILocation(line: 107, column: 21, scope: !430)
!432 = !DILocation(line: 107, column: 10, scope: !430)
!433 = !DILocation(line: 107, column: 28, scope: !434)
!434 = distinct !DILexicalBlock(scope: !430, file: !31, line: 107, column: 5)
!435 = !DILocation(line: 107, column: 30, scope: !434)
!436 = !DILocation(line: 107, column: 5, scope: !430)
!437 = !DILocation(line: 108, column: 33, scope: !438)
!438 = distinct !DILexicalBlock(scope: !434, file: !31, line: 107, column: 47)
!439 = !DILocation(line: 108, column: 31, scope: !438)
!440 = !DILocation(line: 108, column: 56, scope: !438)
!441 = !DILocation(line: 108, column: 48, scope: !438)
!442 = !DILocation(line: 108, column: 15, scope: !438)
!443 = !DILocation(line: 109, column: 5, scope: !438)
!444 = !DILocation(line: 107, column: 43, scope: !434)
!445 = !DILocation(line: 107, column: 5, scope: !434)
!446 = distinct !{!446, !436, !447, !194}
!447 = !DILocation(line: 109, column: 5, scope: !430)
!448 = !DILocalVariable(name: "i", scope: !449, file: !31, line: 110, type: !14)
!449 = distinct !DILexicalBlock(scope: !421, file: !31, line: 110, column: 5)
!450 = !DILocation(line: 110, column: 21, scope: !449)
!451 = !DILocation(line: 110, column: 10, scope: !449)
!452 = !DILocation(line: 110, column: 28, scope: !453)
!453 = distinct !DILexicalBlock(scope: !449, file: !31, line: 110, column: 5)
!454 = !DILocation(line: 110, column: 30, scope: !453)
!455 = !DILocation(line: 110, column: 5, scope: !449)
!456 = !DILocation(line: 111, column: 44, scope: !457)
!457 = distinct !DILexicalBlock(scope: !453, file: !31, line: 110, column: 47)
!458 = !DILocation(line: 111, column: 42, scope: !457)
!459 = !DILocation(line: 111, column: 31, scope: !457)
!460 = !DILocation(line: 111, column: 67, scope: !457)
!461 = !DILocation(line: 111, column: 59, scope: !457)
!462 = !DILocation(line: 111, column: 15, scope: !457)
!463 = !DILocation(line: 112, column: 5, scope: !457)
!464 = !DILocation(line: 110, column: 43, scope: !453)
!465 = !DILocation(line: 110, column: 5, scope: !453)
!466 = distinct !{!466, !455, !467, !194}
!467 = !DILocation(line: 112, column: 5, scope: !449)
!468 = !DILocalVariable(name: "i", scope: !469, file: !31, line: 114, type: !14)
!469 = distinct !DILexicalBlock(scope: !421, file: !31, line: 114, column: 5)
!470 = !DILocation(line: 114, column: 21, scope: !469)
!471 = !DILocation(line: 114, column: 10, scope: !469)
!472 = !DILocation(line: 114, column: 28, scope: !473)
!473 = distinct !DILexicalBlock(scope: !469, file: !31, line: 114, column: 5)
!474 = !DILocation(line: 114, column: 30, scope: !473)
!475 = !DILocation(line: 114, column: 5, scope: !469)
!476 = !DILocation(line: 115, column: 30, scope: !477)
!477 = distinct !DILexicalBlock(scope: !473, file: !31, line: 114, column: 47)
!478 = !DILocation(line: 115, column: 28, scope: !477)
!479 = !DILocation(line: 115, column: 15, scope: !477)
!480 = !DILocation(line: 116, column: 5, scope: !477)
!481 = !DILocation(line: 114, column: 43, scope: !473)
!482 = !DILocation(line: 114, column: 5, scope: !473)
!483 = distinct !{!483, !475, !484, !194}
!484 = !DILocation(line: 116, column: 5, scope: !469)
!485 = !DILocalVariable(name: "found", scope: !421, file: !31, line: 119, type: !139)
!486 = !DILocation(line: 119, column: 9, scope: !421)
!487 = !DILocalVariable(name: "i", scope: !488, file: !31, line: 120, type: !139)
!488 = distinct !DILexicalBlock(scope: !421, file: !31, line: 120, column: 5)
!489 = !DILocation(line: 120, column: 14, scope: !488)
!490 = !DILocation(line: 120, column: 10, scope: !488)
!491 = !DILocation(line: 120, column: 21, scope: !492)
!492 = distinct !DILexicalBlock(scope: !488, file: !31, line: 120, column: 5)
!493 = !DILocation(line: 120, column: 23, scope: !492)
!494 = !DILocation(line: 120, column: 5, scope: !488)
!495 = !DILocalVariable(name: "j", scope: !496, file: !31, line: 121, type: !139)
!496 = distinct !DILexicalBlock(scope: !497, file: !31, line: 121, column: 9)
!497 = distinct !DILexicalBlock(scope: !492, file: !31, line: 120, column: 44)
!498 = !DILocation(line: 121, column: 18, scope: !496)
!499 = !DILocation(line: 121, column: 14, scope: !496)
!500 = !DILocation(line: 121, column: 25, scope: !501)
!501 = distinct !DILexicalBlock(scope: !496, file: !31, line: 121, column: 9)
!502 = !DILocation(line: 121, column: 27, scope: !501)
!503 = !DILocation(line: 121, column: 9, scope: !496)
!504 = !DILocation(line: 122, column: 23, scope: !505)
!505 = distinct !DILexicalBlock(scope: !506, file: !31, line: 122, column: 17)
!506 = distinct !DILexicalBlock(scope: !501, file: !31, line: 121, column: 48)
!507 = !DILocation(line: 122, column: 17, scope: !505)
!508 = !DILocation(line: 122, column: 35, scope: !505)
!509 = !DILocation(line: 122, column: 29, scope: !505)
!510 = !DILocation(line: 122, column: 26, scope: !505)
!511 = !DILocation(line: 122, column: 17, scope: !506)
!512 = !DILocation(line: 123, column: 23, scope: !513)
!513 = distinct !DILexicalBlock(scope: !505, file: !31, line: 122, column: 39)
!514 = !DILocation(line: 123, column: 17, scope: !513)
!515 = !DILocation(line: 123, column: 26, scope: !513)
!516 = !DILocation(line: 124, column: 22, scope: !513)
!517 = !DILocation(line: 125, column: 17, scope: !513)
!518 = !DILocation(line: 127, column: 9, scope: !506)
!519 = !DILocation(line: 121, column: 44, scope: !501)
!520 = !DILocation(line: 121, column: 9, scope: !501)
!521 = distinct !{!521, !503, !522, !194}
!522 = !DILocation(line: 127, column: 9, scope: !496)
!523 = !DILocation(line: 128, column: 5, scope: !497)
!524 = !DILocation(line: 120, column: 40, scope: !492)
!525 = !DILocation(line: 120, column: 5, scope: !492)
!526 = distinct !{!526, !494, !527, !194}
!527 = !DILocation(line: 128, column: 5, scope: !488)
!528 = !DILocation(line: 129, column: 5, scope: !529)
!529 = distinct !DILexicalBlock(scope: !530, file: !31, line: 129, column: 5)
!530 = distinct !DILexicalBlock(scope: !421, file: !31, line: 129, column: 5)
!531 = !DILocation(line: 129, column: 5, scope: !530)
!532 = !DILocalVariable(name: "x", scope: !421, file: !31, line: 130, type: !23)
!533 = !DILocation(line: 130, column: 15, scope: !421)
!534 = !DILocation(line: 130, column: 19, scope: !421)
!535 = !DILocation(line: 131, column: 5, scope: !536)
!536 = distinct !DILexicalBlock(scope: !537, file: !31, line: 131, column: 5)
!537 = distinct !DILexicalBlock(scope: !421, file: !31, line: 131, column: 5)
!538 = !DILocation(line: 131, column: 5, scope: !537)
!539 = !DILocalVariable(name: "r", scope: !421, file: !31, line: 133, type: !18)
!540 = !DILocation(line: 133, column: 11, scope: !421)
!541 = !DILocalVariable(name: "ret", scope: !421, file: !31, line: 134, type: !218)
!542 = !DILocation(line: 134, column: 19, scope: !421)
!543 = !DILocation(line: 134, column: 25, scope: !421)
!544 = !DILocation(line: 135, column: 5, scope: !545)
!545 = distinct !DILexicalBlock(scope: !546, file: !31, line: 135, column: 5)
!546 = distinct !DILexicalBlock(scope: !421, file: !31, line: 135, column: 5)
!547 = !DILocation(line: 135, column: 5, scope: !546)
!548 = !DILocation(line: 137, column: 5, scope: !421)
!549 = !DILocation(line: 137, column: 5, scope: !550)
!550 = distinct !DILexicalBlock(scope: !421, file: !31, line: 137, column: 5)
!551 = !DILocation(line: 137, column: 5, scope: !552)
!552 = distinct !DILexicalBlock(scope: !550, file: !31, line: 137, column: 5)
!553 = !DILocation(line: 137, column: 5, scope: !554)
!554 = distinct !DILexicalBlock(scope: !552, file: !31, line: 137, column: 5)
!555 = !DILocation(line: 137, column: 5, scope: !556)
!556 = distinct !DILexicalBlock(scope: !554, file: !31, line: 137, column: 5)
!557 = !DILocation(line: 137, column: 5, scope: !558)
!558 = distinct !DILexicalBlock(scope: !556, file: !31, line: 137, column: 5)
!559 = !DILocation(line: 139, column: 5, scope: !421)
!560 = distinct !DISubprogram(name: "bounded_mpmc_init", scope: !80, file: !80, line: 50, type: !561, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!561 = !DISubroutineType(types: !562)
!562 = !{null, !219, !93, !23}
!563 = !DILocalVariable(name: "q", arg: 1, scope: !560, file: !80, line: 50, type: !219)
!564 = !DILocation(line: 50, column: 35, scope: !560)
!565 = !DILocalVariable(name: "b", arg: 2, scope: !560, file: !80, line: 50, type: !93)
!566 = !DILocation(line: 50, column: 45, scope: !560)
!567 = !DILocalVariable(name: "s", arg: 3, scope: !560, file: !80, line: 50, type: !23)
!568 = !DILocation(line: 50, column: 58, scope: !560)
!569 = !DILocation(line: 52, column: 5, scope: !570)
!570 = distinct !DILexicalBlock(scope: !571, file: !80, line: 52, column: 5)
!571 = distinct !DILexicalBlock(scope: !560, file: !80, line: 52, column: 5)
!572 = !DILocation(line: 52, column: 5, scope: !571)
!573 = !DILocation(line: 53, column: 5, scope: !574)
!574 = distinct !DILexicalBlock(scope: !575, file: !80, line: 53, column: 5)
!575 = distinct !DILexicalBlock(scope: !560, file: !80, line: 53, column: 5)
!576 = !DILocation(line: 53, column: 5, scope: !575)
!577 = !DILocation(line: 55, column: 15, scope: !560)
!578 = !DILocation(line: 55, column: 5, scope: !560)
!579 = !DILocation(line: 55, column: 8, scope: !560)
!580 = !DILocation(line: 55, column: 13, scope: !560)
!581 = !DILocation(line: 56, column: 15, scope: !560)
!582 = !DILocation(line: 56, column: 5, scope: !560)
!583 = !DILocation(line: 56, column: 8, scope: !560)
!584 = !DILocation(line: 56, column: 13, scope: !560)
!585 = !DILocation(line: 57, column: 21, scope: !560)
!586 = !DILocation(line: 57, column: 24, scope: !560)
!587 = !DILocation(line: 57, column: 5, scope: !560)
!588 = !DILocation(line: 58, column: 21, scope: !560)
!589 = !DILocation(line: 58, column: 24, scope: !560)
!590 = !DILocation(line: 58, column: 5, scope: !560)
!591 = !DILocation(line: 59, column: 21, scope: !560)
!592 = !DILocation(line: 59, column: 24, scope: !560)
!593 = !DILocation(line: 59, column: 5, scope: !560)
!594 = !DILocation(line: 60, column: 21, scope: !560)
!595 = !DILocation(line: 60, column: 24, scope: !560)
!596 = !DILocation(line: 60, column: 5, scope: !560)
!597 = !DILocation(line: 61, column: 1, scope: !560)
!598 = distinct !DISubprogram(name: "vatomic32_read", scope: !407, file: !407, line: 171, type: !398, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!599 = !DILocalVariable(name: "a", arg: 1, scope: !598, file: !407, line: 171, type: !400)
!600 = !DILocation(line: 171, column: 29, scope: !598)
!601 = !DILocation(line: 173, column: 5, scope: !598)
!602 = !{i64 2148170772}
!603 = !DILocalVariable(name: "tmp", scope: !598, file: !407, line: 174, type: !23)
!604 = !DILocation(line: 174, column: 15, scope: !598)
!605 = !DILocation(line: 175, column: 10, scope: !598)
!606 = !DILocation(line: 175, column: 13, scope: !598)
!607 = !DILocation(line: 174, column: 32, scope: !598)
!608 = !DILocation(line: 176, column: 5, scope: !598)
!609 = !{i64 2148170818}
!610 = !DILocation(line: 177, column: 12, scope: !598)
!611 = !DILocation(line: 177, column: 5, scope: !598)
!612 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !407, file: !407, line: 186, type: !398, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!613 = !DILocalVariable(name: "a", arg: 1, scope: !612, file: !407, line: 186, type: !400)
!614 = !DILocation(line: 186, column: 33, scope: !612)
!615 = !DILocation(line: 188, column: 5, scope: !612)
!616 = !{i64 2148170856}
!617 = !DILocalVariable(name: "tmp", scope: !612, file: !407, line: 189, type: !23)
!618 = !DILocation(line: 189, column: 15, scope: !612)
!619 = !DILocation(line: 190, column: 10, scope: !612)
!620 = !DILocation(line: 190, column: 13, scope: !612)
!621 = !DILocation(line: 189, column: 32, scope: !612)
!622 = !DILocation(line: 191, column: 5, scope: !612)
!623 = !{i64 2148170902}
!624 = !DILocation(line: 192, column: 12, scope: !612)
!625 = !DILocation(line: 192, column: 5, scope: !612)
!626 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rel", scope: !407, file: !407, line: 1127, type: !627, scopeLine: 1128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!627 = !DISubroutineType(types: !628)
!628 = !{!23, !400, !23, !23}
!629 = !DILocalVariable(name: "a", arg: 1, scope: !626, file: !407, line: 1127, type: !400)
!630 = !DILocation(line: 1127, column: 36, scope: !626)
!631 = !DILocalVariable(name: "e", arg: 2, scope: !626, file: !407, line: 1127, type: !23)
!632 = !DILocation(line: 1127, column: 49, scope: !626)
!633 = !DILocalVariable(name: "v", arg: 3, scope: !626, file: !407, line: 1127, type: !23)
!634 = !DILocation(line: 1127, column: 62, scope: !626)
!635 = !DILocalVariable(name: "exp", scope: !626, file: !407, line: 1129, type: !23)
!636 = !DILocation(line: 1129, column: 15, scope: !626)
!637 = !DILocation(line: 1129, column: 32, scope: !626)
!638 = !DILocation(line: 1130, column: 5, scope: !626)
!639 = !{i64 2148176228}
!640 = !DILocation(line: 1131, column: 34, scope: !626)
!641 = !DILocation(line: 1131, column: 37, scope: !626)
!642 = !DILocation(line: 1131, column: 58, scope: !626)
!643 = !DILocation(line: 1131, column: 5, scope: !626)
!644 = !DILocation(line: 1134, column: 5, scope: !626)
!645 = !{i64 2148176282}
!646 = !DILocation(line: 1135, column: 12, scope: !626)
!647 = !DILocation(line: 1135, column: 5, scope: !626)
!648 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !397, file: !397, line: 4390, type: !649, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!649 = !DISubroutineType(types: !650)
!650 = !{!23, !400, !23}
!651 = !DILocalVariable(name: "a", arg: 1, scope: !648, file: !397, line: 4390, type: !400)
!652 = !DILocation(line: 4390, column: 37, scope: !648)
!653 = !DILocalVariable(name: "c", arg: 2, scope: !648, file: !397, line: 4390, type: !23)
!654 = !DILocation(line: 4390, column: 50, scope: !648)
!655 = !DILocalVariable(name: "ret", scope: !648, file: !397, line: 4392, type: !23)
!656 = !DILocation(line: 4392, column: 15, scope: !648)
!657 = !DILocation(line: 4392, column: 21, scope: !648)
!658 = !DILocalVariable(name: "o", scope: !648, file: !397, line: 4393, type: !23)
!659 = !DILocation(line: 4393, column: 15, scope: !648)
!660 = !DILocation(line: 4394, column: 5, scope: !661)
!661 = distinct !DILexicalBlock(scope: !648, file: !397, line: 4394, column: 5)
!662 = !DILocation(line: 4394, column: 5, scope: !663)
!663 = distinct !DILexicalBlock(scope: !661, file: !397, line: 4394, column: 5)
!664 = !DILocation(line: 4395, column: 9, scope: !665)
!665 = distinct !DILexicalBlock(scope: !663, file: !397, line: 4394, column: 52)
!666 = !DILocation(line: 4395, column: 9, scope: !667)
!667 = distinct !DILexicalBlock(scope: !665, file: !397, line: 4395, column: 9)
!668 = !DILocation(line: 4396, column: 15, scope: !665)
!669 = !DILocation(line: 4396, column: 13, scope: !665)
!670 = !DILocation(line: 4397, column: 5, scope: !665)
!671 = distinct !{!671, !660, !672, !194}
!672 = !DILocation(line: 4397, column: 5, scope: !661)
!673 = !DILocation(line: 4398, column: 12, scope: !648)
!674 = !DILocation(line: 4398, column: 5, scope: !648)
!675 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !407, file: !407, line: 446, type: !676, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!676 = !DISubroutineType(types: !677)
!677 = !{null, !400, !23}
!678 = !DILocalVariable(name: "a", arg: 1, scope: !675, file: !407, line: 446, type: !400)
!679 = !DILocation(line: 446, column: 34, scope: !675)
!680 = !DILocalVariable(name: "v", arg: 2, scope: !675, file: !407, line: 446, type: !23)
!681 = !DILocation(line: 446, column: 47, scope: !675)
!682 = !DILocation(line: 448, column: 5, scope: !675)
!683 = !{i64 2148172368}
!684 = !DILocation(line: 449, column: 23, scope: !675)
!685 = !DILocation(line: 449, column: 26, scope: !675)
!686 = !DILocation(line: 449, column: 30, scope: !675)
!687 = !DILocation(line: 449, column: 5, scope: !675)
!688 = !DILocation(line: 450, column: 5, scope: !675)
!689 = !{i64 2148172414}
!690 = !DILocation(line: 451, column: 1, scope: !675)
!691 = distinct !DISubprogram(name: "verification_loop_begin", scope: !277, file: !277, line: 28, type: !278, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!692 = !DILocation(line: 31, column: 1, scope: !691)
!693 = distinct !DISubprogram(name: "verification_spin_start", scope: !277, file: !277, line: 33, type: !278, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!694 = !DILocation(line: 36, column: 1, scope: !693)
!695 = distinct !DISubprogram(name: "verification_spin_end", scope: !277, file: !277, line: 38, type: !696, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!696 = !DISubroutineType(types: !697)
!697 = !{null, !139}
!698 = !DILocalVariable(name: "v", arg: 1, scope: !695, file: !277, line: 38, type: !139)
!699 = !DILocation(line: 38, column: 27, scope: !695)
!700 = !DILocation(line: 41, column: 1, scope: !695)
!701 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !397, file: !397, line: 4407, type: !649, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!702 = !DILocalVariable(name: "a", arg: 1, scope: !701, file: !397, line: 4407, type: !400)
!703 = !DILocation(line: 4407, column: 37, scope: !701)
!704 = !DILocalVariable(name: "c", arg: 2, scope: !701, file: !397, line: 4407, type: !23)
!705 = !DILocation(line: 4407, column: 50, scope: !701)
!706 = !DILocalVariable(name: "ret", scope: !701, file: !397, line: 4409, type: !23)
!707 = !DILocation(line: 4409, column: 15, scope: !701)
!708 = !DILocation(line: 4409, column: 21, scope: !701)
!709 = !DILocalVariable(name: "o", scope: !701, file: !397, line: 4410, type: !23)
!710 = !DILocation(line: 4410, column: 15, scope: !701)
!711 = !DILocation(line: 4411, column: 5, scope: !712)
!712 = distinct !DILexicalBlock(scope: !701, file: !397, line: 4411, column: 5)
!713 = !DILocation(line: 4411, column: 5, scope: !714)
!714 = distinct !DILexicalBlock(scope: !712, file: !397, line: 4411, column: 5)
!715 = !DILocation(line: 4412, column: 9, scope: !716)
!716 = distinct !DILexicalBlock(scope: !714, file: !397, line: 4411, column: 52)
!717 = !DILocation(line: 4412, column: 9, scope: !718)
!718 = distinct !DILexicalBlock(scope: !716, file: !397, line: 4412, column: 9)
!719 = !DILocation(line: 4413, column: 15, scope: !716)
!720 = !DILocation(line: 4413, column: 13, scope: !716)
!721 = !DILocation(line: 4414, column: 5, scope: !716)
!722 = distinct !{!722, !711, !723, !194}
!723 = !DILocation(line: 4414, column: 5, scope: !712)
!724 = !DILocation(line: 4415, column: 12, scope: !701)
!725 = !DILocation(line: 4415, column: 5, scope: !701)
!726 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !407, file: !407, line: 2446, type: !649, scopeLine: 2447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!727 = !DILocalVariable(name: "a", arg: 1, scope: !726, file: !407, line: 2446, type: !400)
!728 = !DILocation(line: 2446, column: 36, scope: !726)
!729 = !DILocalVariable(name: "v", arg: 2, scope: !726, file: !407, line: 2446, type: !23)
!730 = !DILocation(line: 2446, column: 49, scope: !726)
!731 = !DILocation(line: 2448, column: 5, scope: !726)
!732 = !{i64 2148183480}
!733 = !DILocalVariable(name: "tmp", scope: !726, file: !407, line: 2449, type: !23)
!734 = !DILocation(line: 2449, column: 15, scope: !726)
!735 = !DILocation(line: 2450, column: 10, scope: !726)
!736 = !DILocation(line: 2450, column: 13, scope: !726)
!737 = !DILocation(line: 2450, column: 17, scope: !726)
!738 = !DILocation(line: 2449, column: 32, scope: !726)
!739 = !DILocation(line: 2451, column: 5, scope: !726)
!740 = !{i64 2148183526}
!741 = !DILocation(line: 2452, column: 12, scope: !726)
!742 = !DILocation(line: 2452, column: 5, scope: !726)
!743 = distinct !DISubprogram(name: "vatomic32_init", scope: !397, file: !397, line: 4190, type: !676, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!744 = !DILocalVariable(name: "a", arg: 1, scope: !743, file: !397, line: 4190, type: !400)
!745 = !DILocation(line: 4190, column: 29, scope: !743)
!746 = !DILocalVariable(name: "v", arg: 2, scope: !743, file: !397, line: 4190, type: !23)
!747 = !DILocation(line: 4190, column: 42, scope: !743)
!748 = !DILocation(line: 4192, column: 21, scope: !743)
!749 = !DILocation(line: 4192, column: 24, scope: !743)
!750 = !DILocation(line: 4192, column: 5, scope: !743)
!751 = !DILocation(line: 4193, column: 1, scope: !743)
!752 = distinct !DISubprogram(name: "vatomic32_write", scope: !407, file: !407, line: 433, type: !676, scopeLine: 434, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!753 = !DILocalVariable(name: "a", arg: 1, scope: !752, file: !407, line: 433, type: !400)
!754 = !DILocation(line: 433, column: 30, scope: !752)
!755 = !DILocalVariable(name: "v", arg: 2, scope: !752, file: !407, line: 433, type: !23)
!756 = !DILocation(line: 433, column: 43, scope: !752)
!757 = !DILocation(line: 435, column: 5, scope: !752)
!758 = !{i64 2148172284}
!759 = !DILocation(line: 436, column: 23, scope: !752)
!760 = !DILocation(line: 436, column: 26, scope: !752)
!761 = !DILocation(line: 436, column: 30, scope: !752)
!762 = !DILocation(line: 436, column: 5, scope: !752)
!763 = !DILocation(line: 437, column: 5, scope: !752)
!764 = !{i64 2148172330}
!765 = !DILocation(line: 438, column: 1, scope: !752)
