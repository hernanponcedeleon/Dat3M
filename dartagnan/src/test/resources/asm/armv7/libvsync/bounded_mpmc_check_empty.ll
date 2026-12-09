; ModuleID = '/opt/libvsync/test/queue/bounded_mpmc_check_empty.c'
source_filename = "/opt/libvsync/test/queue/bounded_mpmc_check_empty.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.bounded_mpmc_s = type { %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, ptr, i32 }
%struct.vatomic32_s = type { i32 }
%struct.xbo_s = type { i32, i32, i32, i32 }

@g_val = dso_local global [40 x i32] zeroinitializer, align 4, !dbg !0
@g_queue = dso_local global %struct.bounded_mpmc_s zeroinitializer, align 4, !dbg !70
@g_cs_x = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !96
@.str = private unnamed_addr constant [15 x i8] c"idx < (20 * 2)\00", align 1, !dbg !24
@.str.1 = private unnamed_addr constant [52 x i8] c"/opt/libvsync/test/queue/bounded_mpmc_check_empty.c\00", align 1, !dbg !31
@__PRETTY_FUNCTION__.reader = private unnamed_addr constant [21 x i8] c"void *reader(void *)\00", align 1, !dbg !36
@g_ret = dso_local global [40 x i32] zeroinitializer, align 4, !dbg !93
@.str.2 = private unnamed_addr constant [16 x i8] c"g_ret[idx] != 0\00", align 1, !dbg !42
@g_buf = dso_local global [40 x ptr] zeroinitializer, align 4, !dbg !65
@.str.3 = private unnamed_addr constant [18 x i8] c"found == (20 * 2)\00", align 1, !dbg !47
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !52
@.str.4 = private unnamed_addr constant [14 x i8] c"x == (20 * 2)\00", align 1, !dbg !55
@.str.5 = private unnamed_addr constant [27 x i8] c"ret == QUEUE_BOUNDED_EMPTY\00", align 1, !dbg !60
@.str.6 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1, !dbg !98
@.str.7 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1, !dbg !100
@.str.8 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_mpmc.h\00", align 1, !dbg !105
@__PRETTY_FUNCTION__.bounded_mpmc_init = private unnamed_addr constant [61 x i8] c"void bounded_mpmc_init(bounded_mpmc_t *, void **, vuint32_t)\00", align 1, !dbg !110
@.str.9 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1, !dbg !115
@.str.10 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1, !dbg !120

; Function Attrs: noinline nounwind optnone
define dso_local ptr @writer(ptr noundef %0) #0 !dbg !133 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !137, !DIExpression(), !138)
    #dbg_declare(ptr %3, !139, !DIExpression(), !140)
  %7 = load ptr, ptr %2, align 4, !dbg !141
  %8 = ptrtoint ptr %7 to i32, !dbg !142
  store i32 %8, ptr %3, align 4, !dbg !140
    #dbg_declare(ptr %4, !143, !DIExpression(), !152)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !153
    #dbg_declare(ptr %5, !154, !DIExpression(), !156)
  store i32 0, ptr %5, align 4, !dbg !156
  br label %9, !dbg !157

9:                                                ; preds = %31, %1
  %10 = load i32, ptr %5, align 4, !dbg !158
  %11 = icmp ult i32 %10, 20, !dbg !160
  br i1 %11, label %12, label %34, !dbg !161

12:                                               ; preds = %9
    #dbg_declare(ptr %6, !162, !DIExpression(), !164)
  %13 = load i32, ptr %3, align 4, !dbg !165
  %14 = mul i32 %13, 20, !dbg !166
  %15 = load i32, ptr %5, align 4, !dbg !167
  %16 = add i32 %14, %15, !dbg !168
  store i32 %16, ptr %6, align 4, !dbg !164
  %17 = load i32, ptr %3, align 4, !dbg !169
  %18 = mul i32 %17, 10, !dbg !170
  %19 = load i32, ptr %5, align 4, !dbg !171
  %20 = add i32 %18, %19, !dbg !172
  %21 = add i32 %20, 1, !dbg !173
  %22 = load i32, ptr %6, align 4, !dbg !174
  %23 = getelementptr inbounds [40 x i32], ptr @g_val, i32 0, i32 %22, !dbg !175
  store i32 %21, ptr %23, align 4, !dbg !176
  br label %24, !dbg !177

24:                                               ; preds = %29, %12
  %25 = load i32, ptr %6, align 4, !dbg !178
  %26 = getelementptr inbounds [40 x i32], ptr @g_val, i32 0, i32 %25, !dbg !179
  %27 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %26), !dbg !180
  %28 = icmp ne i32 %27, 0, !dbg !181
  br i1 %28, label %29, label %30, !dbg !177

29:                                               ; preds = %24
  call void @verification_ignore(), !dbg !182
  br label %24, !dbg !177, !llvm.loop !184

30:                                               ; preds = %24
  call void @xbo_reset(ptr noundef %4), !dbg !187
  br label %31, !dbg !188

31:                                               ; preds = %30
  %32 = load i32, ptr %5, align 4, !dbg !189
  %33 = add i32 %32, 1, !dbg !189
  store i32 %33, ptr %5, align 4, !dbg !189
  br label %9, !dbg !190, !llvm.loop !191

34:                                               ; preds = %9
  ret ptr null, !dbg !193
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_init(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 !dbg !194 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !198, !DIExpression(), !199)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !200, !DIExpression(), !201)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !202, !DIExpression(), !203)
  store i32 %3, ptr %8, align 4
    #dbg_declare(ptr %8, !204, !DIExpression(), !205)
  %9 = load i32, ptr %6, align 4, !dbg !206
  %10 = load ptr, ptr %5, align 4, !dbg !207
  %11 = getelementptr inbounds %struct.xbo_s, ptr %10, i32 0, i32 3, !dbg !208
  store i32 %9, ptr %11, align 4, !dbg !209
  %12 = load ptr, ptr %5, align 4, !dbg !210
  %13 = getelementptr inbounds %struct.xbo_s, ptr %12, i32 0, i32 0, !dbg !211
  store i32 %9, ptr %13, align 4, !dbg !212
  %14 = load i32, ptr %7, align 4, !dbg !213
  %15 = load ptr, ptr %5, align 4, !dbg !214
  %16 = getelementptr inbounds %struct.xbo_s, ptr %15, i32 0, i32 1, !dbg !215
  store i32 %14, ptr %16, align 4, !dbg !216
  %17 = load i32, ptr %8, align 4, !dbg !217
  %18 = load ptr, ptr %5, align 4, !dbg !218
  %19 = getelementptr inbounds %struct.xbo_s, ptr %18, i32 0, i32 2, !dbg !219
  store i32 %17, ptr %19, align 4, !dbg !220
  ret void, !dbg !221
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_enq(ptr noundef %0, ptr noundef %1) #0 !dbg !222 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !227, !DIExpression(), !228)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !229, !DIExpression(), !230)
    #dbg_declare(ptr %6, !231, !DIExpression(), !232)
    #dbg_declare(ptr %7, !233, !DIExpression(), !234)
  %8 = load ptr, ptr %4, align 4, !dbg !235
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 0, !dbg !236
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !237
  store i32 %10, ptr %6, align 4, !dbg !238
  %11 = load i32, ptr %6, align 4, !dbg !239
  %12 = load ptr, ptr %4, align 4, !dbg !241
  %13 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %12, i32 0, i32 3, !dbg !242
  %14 = call i32 @vatomic32_read_rlx(ptr noundef %13), !dbg !243
  %15 = sub i32 %11, %14, !dbg !244
  %16 = load ptr, ptr %4, align 4, !dbg !245
  %17 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %16, i32 0, i32 5, !dbg !246
  %18 = load i32, ptr %17, align 4, !dbg !246
  %19 = icmp eq i32 %15, %18, !dbg !247
  br i1 %19, label %20, label %21, !dbg !248

20:                                               ; preds = %2
  store i32 1, ptr %3, align 4, !dbg !249
  br label %50, !dbg !249

21:                                               ; preds = %2
  %22 = load i32, ptr %6, align 4, !dbg !251
  %23 = add i32 %22, 1, !dbg !252
  store i32 %23, ptr %7, align 4, !dbg !253
  %24 = load ptr, ptr %4, align 4, !dbg !254
  %25 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %24, i32 0, i32 0, !dbg !256
  %26 = load i32, ptr %6, align 4, !dbg !257
  %27 = load i32, ptr %7, align 4, !dbg !258
  %28 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %25, i32 noundef %26, i32 noundef %27), !dbg !259
  %29 = load i32, ptr %6, align 4, !dbg !260
  %30 = icmp ne i32 %28, %29, !dbg !261
  br i1 %30, label %31, label %32, !dbg !262

31:                                               ; preds = %21
  store i32 3, ptr %3, align 4, !dbg !263
  br label %50, !dbg !263

32:                                               ; preds = %21
  %33 = load ptr, ptr %5, align 4, !dbg !265
  %34 = load ptr, ptr %4, align 4, !dbg !266
  %35 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %34, i32 0, i32 4, !dbg !267
  %36 = load ptr, ptr %35, align 4, !dbg !267
  %37 = load i32, ptr %6, align 4, !dbg !268
  %38 = load ptr, ptr %4, align 4, !dbg !269
  %39 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %38, i32 0, i32 5, !dbg !270
  %40 = load i32, ptr %39, align 4, !dbg !270
  %41 = urem i32 %37, %40, !dbg !271
  %42 = getelementptr inbounds ptr, ptr %36, i32 %41, !dbg !266
  store ptr %33, ptr %42, align 4, !dbg !272
  %43 = load ptr, ptr %4, align 4, !dbg !273
  %44 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %43, i32 0, i32 1, !dbg !274
  %45 = load i32, ptr %6, align 4, !dbg !275
  %46 = call i32 @vatomic32_await_eq_acq(ptr noundef %44, i32 noundef %45), !dbg !276
  %47 = load ptr, ptr %4, align 4, !dbg !277
  %48 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %47, i32 0, i32 1, !dbg !278
  %49 = load i32, ptr %7, align 4, !dbg !279
  call void @vatomic32_write_rel(ptr noundef %48, i32 noundef %49), !dbg !280
  store i32 0, ptr %3, align 4, !dbg !281
  br label %50, !dbg !281

50:                                               ; preds = %32, %31, %20
  %51 = load i32, ptr %3, align 4, !dbg !282
  ret i32 %51, !dbg !282
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_ignore() #0 !dbg !283 {
  ret void, !dbg !287
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_reset(ptr noundef %0) #0 !dbg !288 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !291, !DIExpression(), !292)
  %3 = load ptr, ptr %2, align 4, !dbg !293
  %4 = getelementptr inbounds %struct.xbo_s, ptr %3, i32 0, i32 0, !dbg !294
  %5 = load i32, ptr %4, align 4, !dbg !294
  %6 = load ptr, ptr %2, align 4, !dbg !295
  %7 = getelementptr inbounds %struct.xbo_s, ptr %6, i32 0, i32 3, !dbg !296
  store i32 %5, ptr %7, align 4, !dbg !297
  ret void, !dbg !298
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @reader(ptr noundef %0) #0 !dbg !299 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !300, !DIExpression(), !301)
    #dbg_declare(ptr %3, !302, !DIExpression(), !303)
  %7 = load ptr, ptr %2, align 4, !dbg !304
  %8 = ptrtoint ptr %7 to i32, !dbg !305
  store i32 %8, ptr %3, align 4, !dbg !303
  br label %9, !dbg !306

9:                                                ; preds = %1
  br label %10, !dbg !307

10:                                               ; preds = %9
  %11 = load i32, ptr %3, align 4, !dbg !309
  br label %12, !dbg !309

12:                                               ; preds = %10
  br label %13, !dbg !311

13:                                               ; preds = %12
  br label %14, !dbg !309

14:                                               ; preds = %13
  br label %15, !dbg !307

15:                                               ; preds = %14
    #dbg_declare(ptr %4, !313, !DIExpression(), !314)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !315
  br label %16, !dbg !316

16:                                               ; preds = %39, %15
    #dbg_declare(ptr %5, !317, !DIExpression(), !319)
  store ptr null, ptr %5, align 4, !dbg !319
  %17 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %5), !dbg !320
  %18 = icmp eq i32 %17, 0, !dbg !322
  br i1 %18, label %19, label %37, !dbg !323

19:                                               ; preds = %16
    #dbg_declare(ptr %6, !324, !DIExpression(), !326)
  %20 = call i32 @vatomic32_get_inc_rlx(ptr noundef @g_cs_x), !dbg !327
  store i32 %20, ptr %6, align 4, !dbg !326
  %21 = load i32, ptr %6, align 4, !dbg !328
  %22 = icmp ult i32 %21, 40, !dbg !328
  br i1 %22, label %23, label %24, !dbg !331

23:                                               ; preds = %19
  br label %25, !dbg !331

24:                                               ; preds = %19
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 86, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !328
  unreachable, !dbg !328

25:                                               ; preds = %23
  %26 = load ptr, ptr %5, align 4, !dbg !332
  %27 = load i32, ptr %26, align 4, !dbg !333
  %28 = load i32, ptr %6, align 4, !dbg !334
  %29 = getelementptr inbounds [40 x i32], ptr @g_ret, i32 0, i32 %28, !dbg !335
  store i32 %27, ptr %29, align 4, !dbg !336
  %30 = load i32, ptr %6, align 4, !dbg !337
  %31 = getelementptr inbounds [40 x i32], ptr @g_ret, i32 0, i32 %30, !dbg !337
  %32 = load i32, ptr %31, align 4, !dbg !337
  %33 = icmp ne i32 %32, 0, !dbg !337
  br i1 %33, label %34, label %35, !dbg !340

34:                                               ; preds = %25
  br label %36, !dbg !340

35:                                               ; preds = %25
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 88, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !337
  unreachable, !dbg !337

36:                                               ; preds = %34
  br label %38, !dbg !341

37:                                               ; preds = %16
  call void @verification_ignore(), !dbg !342
  br label %38

38:                                               ; preds = %37, %36
  call void @xbo_reset(ptr noundef %4), !dbg !344
  br label %39, !dbg !345

39:                                               ; preds = %38
  %40 = call i32 @vatomic32_read_rlx(ptr noundef @g_cs_x), !dbg !346
  %41 = icmp ne i32 %40, 40, !dbg !347
  br i1 %41, label %16, label %42, !dbg !345, !llvm.loop !348

42:                                               ; preds = %39
  ret ptr null, !dbg !350
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_deq(ptr noundef %0, ptr noundef %1) #0 !dbg !351 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !354, !DIExpression(), !355)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !356, !DIExpression(), !357)
    #dbg_declare(ptr %6, !358, !DIExpression(), !359)
    #dbg_declare(ptr %7, !360, !DIExpression(), !361)
  %8 = load ptr, ptr %4, align 4, !dbg !362
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 2, !dbg !363
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !364
  store i32 %10, ptr %6, align 4, !dbg !365
  %11 = load i32, ptr %6, align 4, !dbg !366
  %12 = add i32 %11, 1, !dbg !367
  store i32 %12, ptr %7, align 4, !dbg !368
  %13 = load i32, ptr %6, align 4, !dbg !369
  %14 = load ptr, ptr %4, align 4, !dbg !371
  %15 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %14, i32 0, i32 1, !dbg !372
  %16 = call i32 @vatomic32_read_acq(ptr noundef %15), !dbg !373
  %17 = icmp eq i32 %13, %16, !dbg !374
  br i1 %17, label %18, label %19, !dbg !375

18:                                               ; preds = %2
  store i32 2, ptr %3, align 4, !dbg !376
  br label %47, !dbg !376

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 4, !dbg !378
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 2, !dbg !380
  %22 = load i32, ptr %6, align 4, !dbg !381
  %23 = load i32, ptr %7, align 4, !dbg !382
  %24 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %21, i32 noundef %22, i32 noundef %23), !dbg !383
  %25 = load i32, ptr %6, align 4, !dbg !384
  %26 = icmp ne i32 %24, %25, !dbg !385
  br i1 %26, label %27, label %28, !dbg !386

27:                                               ; preds = %19
  store i32 3, ptr %3, align 4, !dbg !387
  br label %47, !dbg !387

28:                                               ; preds = %19
  %29 = load ptr, ptr %4, align 4, !dbg !389
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 4, !dbg !390
  %31 = load ptr, ptr %30, align 4, !dbg !390
  %32 = load i32, ptr %6, align 4, !dbg !391
  %33 = load ptr, ptr %4, align 4, !dbg !392
  %34 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %33, i32 0, i32 5, !dbg !393
  %35 = load i32, ptr %34, align 4, !dbg !393
  %36 = urem i32 %32, %35, !dbg !394
  %37 = getelementptr inbounds ptr, ptr %31, i32 %36, !dbg !389
  %38 = load ptr, ptr %37, align 4, !dbg !389
  %39 = load ptr, ptr %5, align 4, !dbg !395
  store ptr %38, ptr %39, align 4, !dbg !396
  %40 = load ptr, ptr %4, align 4, !dbg !397
  %41 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %40, i32 0, i32 3, !dbg !398
  %42 = load i32, ptr %6, align 4, !dbg !399
  %43 = call i32 @vatomic32_await_eq_rlx(ptr noundef %41, i32 noundef %42), !dbg !400
  %44 = load ptr, ptr %4, align 4, !dbg !401
  %45 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %44, i32 0, i32 3, !dbg !402
  %46 = load i32, ptr %7, align 4, !dbg !403
  call void @vatomic32_write_rel(ptr noundef %45, i32 noundef %46), !dbg !404
  store i32 0, ptr %3, align 4, !dbg !405
  br label %47, !dbg !405

47:                                               ; preds = %28, %27, %18
  %48 = load i32, ptr %3, align 4, !dbg !406
  ret i32 %48, !dbg !406
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !407 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !412, !DIExpression(), !413)
  %3 = load ptr, ptr %2, align 4, !dbg !414
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !415
  ret i32 %4, !dbg !416
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !417 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !423, !DIExpression(), !424)
    #dbg_declare(ptr %3, !425, !DIExpression(), !426)
  %4 = load ptr, ptr %2, align 4, !dbg !427
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !428
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !429, !srcloc !430
  store i32 %6, ptr %3, align 4, !dbg !429
  %7 = load i32, ptr %3, align 4, !dbg !431
  ret i32 %7, !dbg !432
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !433 {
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
  call void @bounded_mpmc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 40), !dbg !437
    #dbg_declare(ptr %2, !438, !DIExpression(), !445)
    #dbg_declare(ptr %3, !446, !DIExpression(), !448)
  store i32 0, ptr %3, align 4, !dbg !448
  br label %12, !dbg !449

12:                                               ; preds = %21, %0
  %13 = load i32, ptr %3, align 4, !dbg !450
  %14 = icmp ult i32 %13, 2, !dbg !452
  br i1 %14, label %15, label %24, !dbg !453

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !454
  %17 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %16, !dbg !456
  %18 = load i32, ptr %3, align 4, !dbg !457
  %19 = inttoptr i32 %18 to ptr, !dbg !458
  %20 = call i32 @pthread_create(ptr noundef %17, ptr noundef null, ptr noundef @writer, ptr noundef %19) #5, !dbg !459
  br label %21, !dbg !460

21:                                               ; preds = %15
  %22 = load i32, ptr %3, align 4, !dbg !461
  %23 = add i32 %22, 1, !dbg !461
  store i32 %23, ptr %3, align 4, !dbg !461
  br label %12, !dbg !462, !llvm.loop !463

24:                                               ; preds = %12
    #dbg_declare(ptr %4, !465, !DIExpression(), !467)
  store i32 0, ptr %4, align 4, !dbg !467
  br label %25, !dbg !468

25:                                               ; preds = %35, %24
  %26 = load i32, ptr %4, align 4, !dbg !469
  %27 = icmp ult i32 %26, 2, !dbg !471
  br i1 %27, label %28, label %38, !dbg !472

28:                                               ; preds = %25
  %29 = load i32, ptr %4, align 4, !dbg !473
  %30 = add i32 2, %29, !dbg !475
  %31 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %30, !dbg !476
  %32 = load i32, ptr %4, align 4, !dbg !477
  %33 = inttoptr i32 %32 to ptr, !dbg !478
  %34 = call i32 @pthread_create(ptr noundef %31, ptr noundef null, ptr noundef @reader, ptr noundef %33) #5, !dbg !479
  br label %35, !dbg !480

35:                                               ; preds = %28
  %36 = load i32, ptr %4, align 4, !dbg !481
  %37 = add i32 %36, 1, !dbg !481
  store i32 %37, ptr %4, align 4, !dbg !481
  br label %25, !dbg !482, !llvm.loop !483

38:                                               ; preds = %25
    #dbg_declare(ptr %5, !485, !DIExpression(), !487)
  store i32 0, ptr %5, align 4, !dbg !487
  br label %39, !dbg !488

39:                                               ; preds = %47, %38
  %40 = load i32, ptr %5, align 4, !dbg !489
  %41 = icmp ult i32 %40, 4, !dbg !491
  br i1 %41, label %42, label %50, !dbg !492

42:                                               ; preds = %39
  %43 = load i32, ptr %5, align 4, !dbg !493
  %44 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %43, !dbg !495
  %45 = load i32, ptr %44, align 4, !dbg !495
  %46 = call i32 @pthread_join(i32 noundef %45, ptr noundef null), !dbg !496
  br label %47, !dbg !497

47:                                               ; preds = %42
  %48 = load i32, ptr %5, align 4, !dbg !498
  %49 = add i32 %48, 1, !dbg !498
  store i32 %49, ptr %5, align 4, !dbg !498
  br label %39, !dbg !499, !llvm.loop !500

50:                                               ; preds = %39
    #dbg_declare(ptr %6, !502, !DIExpression(), !503)
  store i32 0, ptr %6, align 4, !dbg !503
    #dbg_declare(ptr %7, !504, !DIExpression(), !506)
  store i32 0, ptr %7, align 4, !dbg !506
  br label %51, !dbg !507

51:                                               ; preds = %76, %50
  %52 = load i32, ptr %7, align 4, !dbg !508
  %53 = icmp slt i32 %52, 40, !dbg !510
  br i1 %53, label %54, label %79, !dbg !511

54:                                               ; preds = %51
    #dbg_declare(ptr %8, !512, !DIExpression(), !515)
  store i32 0, ptr %8, align 4, !dbg !515
  br label %55, !dbg !516

55:                                               ; preds = %72, %54
  %56 = load i32, ptr %8, align 4, !dbg !517
  %57 = icmp slt i32 %56, 40, !dbg !519
  br i1 %57, label %58, label %75, !dbg !520

58:                                               ; preds = %55
  %59 = load i32, ptr %7, align 4, !dbg !521
  %60 = getelementptr inbounds [40 x i32], ptr @g_val, i32 0, i32 %59, !dbg !524
  %61 = load i32, ptr %60, align 4, !dbg !524
  %62 = load i32, ptr %8, align 4, !dbg !525
  %63 = getelementptr inbounds [40 x i32], ptr @g_ret, i32 0, i32 %62, !dbg !526
  %64 = load i32, ptr %63, align 4, !dbg !526
  %65 = icmp eq i32 %61, %64, !dbg !527
  br i1 %65, label %66, label %71, !dbg !528

66:                                               ; preds = %58
  %67 = load i32, ptr %7, align 4, !dbg !529
  %68 = getelementptr inbounds [40 x i32], ptr @g_val, i32 0, i32 %67, !dbg !531
  store i32 16777215, ptr %68, align 4, !dbg !532
  %69 = load i32, ptr %6, align 4, !dbg !533
  %70 = add nsw i32 %69, 1, !dbg !533
  store i32 %70, ptr %6, align 4, !dbg !533
  br label %75, !dbg !534

71:                                               ; preds = %58
  br label %72, !dbg !535

72:                                               ; preds = %71
  %73 = load i32, ptr %8, align 4, !dbg !536
  %74 = add nsw i32 %73, 1, !dbg !536
  store i32 %74, ptr %8, align 4, !dbg !536
  br label %55, !dbg !537, !llvm.loop !538

75:                                               ; preds = %66, %55
  br label %76, !dbg !540

76:                                               ; preds = %75
  %77 = load i32, ptr %7, align 4, !dbg !541
  %78 = add nsw i32 %77, 1, !dbg !541
  store i32 %78, ptr %7, align 4, !dbg !541
  br label %51, !dbg !542, !llvm.loop !543

79:                                               ; preds = %51
  %80 = load i32, ptr %6, align 4, !dbg !545
  %81 = icmp eq i32 %80, 40, !dbg !545
  br i1 %81, label %82, label %83, !dbg !548

82:                                               ; preds = %79
  br label %84, !dbg !548

83:                                               ; preds = %79
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 128, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !545
  unreachable, !dbg !545

84:                                               ; preds = %82
    #dbg_declare(ptr %9, !549, !DIExpression(), !550)
  %85 = call i32 @vatomic32_read(ptr noundef @g_cs_x), !dbg !551
  store i32 %85, ptr %9, align 4, !dbg !550
  %86 = load i32, ptr %9, align 4, !dbg !552
  %87 = icmp eq i32 %86, 40, !dbg !552
  br i1 %87, label %88, label %89, !dbg !555

88:                                               ; preds = %84
  br label %90, !dbg !555

89:                                               ; preds = %84
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 130, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !552
  unreachable, !dbg !552

90:                                               ; preds = %88
    #dbg_declare(ptr %10, !556, !DIExpression(), !557)
  store ptr null, ptr %10, align 4, !dbg !557
    #dbg_declare(ptr %11, !558, !DIExpression(), !559)
  %91 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %10), !dbg !560
  store i32 %91, ptr %11, align 4, !dbg !559
  %92 = load i32, ptr %11, align 4, !dbg !561
  %93 = icmp eq i32 %92, 2, !dbg !561
  br i1 %93, label %94, label %95, !dbg !564

94:                                               ; preds = %90
  br label %96, !dbg !564

95:                                               ; preds = %90
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.1, i32 noundef 134, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !561
  unreachable, !dbg !561

96:                                               ; preds = %94
  br label %97, !dbg !565

97:                                               ; preds = %96
  br label %98, !dbg !566

98:                                               ; preds = %97
  %99 = load ptr, ptr %10, align 4, !dbg !568
  br label %100, !dbg !568

100:                                              ; preds = %98
  %101 = load i32, ptr %11, align 4, !dbg !570
  br label %102, !dbg !570

102:                                              ; preds = %100
  %103 = load i32, ptr %9, align 4, !dbg !572
  br label %104, !dbg !572

104:                                              ; preds = %102
  br label %105, !dbg !574

105:                                              ; preds = %104
  br label %106, !dbg !572

106:                                              ; preds = %105
  br label %107, !dbg !570

107:                                              ; preds = %106
  br label %108, !dbg !568

108:                                              ; preds = %107
  br label %109, !dbg !566

109:                                              ; preds = %108
  ret i32 0, !dbg !576
}

; Function Attrs: noinline nounwind optnone
define internal void @bounded_mpmc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !577 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !580, !DIExpression(), !581)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !582, !DIExpression(), !583)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !584, !DIExpression(), !585)
  %7 = load ptr, ptr %5, align 4, !dbg !586
  %8 = icmp ne ptr %7, null, !dbg !586
  br i1 %8, label %9, label %11, !dbg !586

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !589

10:                                               ; preds = %9
  br label %12, !dbg !589

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.8, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !586
  unreachable, !dbg !586

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4, !dbg !590
  %14 = icmp ne i32 %13, 0, !dbg !590
  br i1 %14, label %15, label %17, !dbg !590

15:                                               ; preds = %12
  br i1 true, label %16, label %17, !dbg !593

16:                                               ; preds = %15
  br label %18, !dbg !593

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.8, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !590
  unreachable, !dbg !590

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 4, !dbg !594
  %20 = load ptr, ptr %4, align 4, !dbg !595
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 4, !dbg !596
  store ptr %19, ptr %21, align 4, !dbg !597
  %22 = load i32, ptr %6, align 4, !dbg !598
  %23 = load ptr, ptr %4, align 4, !dbg !599
  %24 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %23, i32 0, i32 5, !dbg !600
  store i32 %22, ptr %24, align 4, !dbg !601
  %25 = load ptr, ptr %4, align 4, !dbg !602
  %26 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %25, i32 0, i32 2, !dbg !603
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !604
  %27 = load ptr, ptr %4, align 4, !dbg !605
  %28 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %27, i32 0, i32 3, !dbg !606
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !607
  %29 = load ptr, ptr %4, align 4, !dbg !608
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 0, !dbg !609
  call void @vatomic32_init(ptr noundef %30, i32 noundef 0), !dbg !610
  %31 = load ptr, ptr %4, align 4, !dbg !611
  %32 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %31, i32 0, i32 1, !dbg !612
  call void @vatomic32_init(ptr noundef %32, i32 noundef 0), !dbg !613
  ret void, !dbg !614
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read(ptr noundef %0) #0 !dbg !615 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !616, !DIExpression(), !617)
    #dbg_declare(ptr %3, !618, !DIExpression(), !619)
  %4 = load ptr, ptr %2, align 4, !dbg !620
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !621
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !622, !srcloc !623
  store i32 %6, ptr %3, align 4, !dbg !622
  %7 = load i32, ptr %3, align 4, !dbg !624
  ret i32 %7, !dbg !625
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !626 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !627, !DIExpression(), !628)
    #dbg_declare(ptr %3, !629, !DIExpression(), !630)
  %4 = load ptr, ptr %2, align 4, !dbg !631
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !632
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !633, !srcloc !634
  store i32 %6, ptr %3, align 4, !dbg !633
  %7 = load i32, ptr %3, align 4, !dbg !635
  ret i32 %7, !dbg !636
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rel(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !637 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !640, !DIExpression(), !641)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !642, !DIExpression(), !643)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !644, !DIExpression(), !645)
    #dbg_declare(ptr %7, !646, !DIExpression(), !647)
    #dbg_declare(ptr %8, !648, !DIExpression(), !649)
  %9 = load i32, ptr %6, align 4, !dbg !650
  %10 = load i32, ptr %5, align 4, !dbg !651
  %11 = load ptr, ptr %4, align 4, !dbg !652
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !653
  %13 = call { i32, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #5, !dbg !654, !srcloc !655
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !654
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !654
  store i32 %14, ptr %7, align 4, !dbg !654
  store i32 %15, ptr %8, align 4, !dbg !654
  %16 = load i32, ptr %7, align 4, !dbg !656
  ret i32 %16, !dbg !657
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !658 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !661, !DIExpression(), !662)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !663, !DIExpression(), !664)
    #dbg_declare(ptr %5, !665, !DIExpression(), !666)
  %7 = load i32, ptr %4, align 4, !dbg !667
  store i32 %7, ptr %5, align 4, !dbg !666
    #dbg_declare(ptr %6, !668, !DIExpression(), !669)
  store i32 0, ptr %6, align 4, !dbg !669
  br label %8, !dbg !670

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4, !dbg !670
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !670
  store i32 %10, ptr %6, align 4, !dbg !670
  %11 = load i32, ptr %4, align 4, !dbg !670
  %12 = icmp ne i32 %10, %11, !dbg !670
  br i1 %12, label %13, label %15, !dbg !670

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !671, !srcloc !673
  %14 = load i32, ptr %6, align 4, !dbg !674
  store i32 %14, ptr %5, align 4, !dbg !675
  br label %8, !dbg !670, !llvm.loop !676

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4, !dbg !678
  ret i32 %16, !dbg !679
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !680 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !683, !DIExpression(), !684)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !685, !DIExpression(), !686)
  %5 = load i32, ptr %4, align 4, !dbg !687
  %6 = load ptr, ptr %3, align 4, !dbg !688
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !689
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !690, !srcloc !691
  ret void, !dbg !692
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !693 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !694, !DIExpression(), !695)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !696, !DIExpression(), !697)
    #dbg_declare(ptr %5, !698, !DIExpression(), !699)
  %7 = load i32, ptr %4, align 4, !dbg !700
  store i32 %7, ptr %5, align 4, !dbg !699
    #dbg_declare(ptr %6, !701, !DIExpression(), !702)
  store i32 0, ptr %6, align 4, !dbg !702
  br label %8, !dbg !703

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4, !dbg !703
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !703
  store i32 %10, ptr %6, align 4, !dbg !703
  %11 = load i32, ptr %4, align 4, !dbg !703
  %12 = icmp ne i32 %10, %11, !dbg !703
  br i1 %12, label %13, label %15, !dbg !703

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !704, !srcloc !706
  %14 = load i32, ptr %6, align 4, !dbg !707
  store i32 %14, ptr %5, align 4, !dbg !708
  br label %8, !dbg !703, !llvm.loop !709

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4, !dbg !711
  ret i32 %16, !dbg !712
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !713 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !716, !DIExpression(), !717)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !718, !DIExpression(), !719)
    #dbg_declare(ptr %5, !720, !DIExpression(), !721)
    #dbg_declare(ptr %6, !722, !DIExpression(), !723)
    #dbg_declare(ptr %7, !724, !DIExpression(), !725)
  %8 = load i32, ptr %4, align 4, !dbg !726
  %9 = load ptr, ptr %3, align 4, !dbg !727
  %10 = getelementptr inbounds %struct.vatomic32_s, ptr %9, i32 0, i32 0, !dbg !728
  %11 = call { i32, i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Aadd $1, $0, $3\0Astrex $2, $1, $4\0Acmp $2, #0\0Abne 1b\0A \0A", "=&r,=&r,=&r,r,*Q,~{memory},~{cc}"(i32 %8, ptr elementtype(i32) %10) #5, !dbg !729, !srcloc !730
  %12 = extractvalue { i32, i32, i32 } %11, 0, !dbg !729
  %13 = extractvalue { i32, i32, i32 } %11, 1, !dbg !729
  %14 = extractvalue { i32, i32, i32 } %11, 2, !dbg !729
  store i32 %12, ptr %5, align 4, !dbg !729
  store i32 %13, ptr %6, align 4, !dbg !729
  store i32 %14, ptr %7, align 4, !dbg !729
  %15 = load i32, ptr %5, align 4, !dbg !731
  ret i32 %15, !dbg !732
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !733 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !734, !DIExpression(), !735)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !736, !DIExpression(), !737)
  %5 = load ptr, ptr %3, align 4, !dbg !738
  %6 = load i32, ptr %4, align 4, !dbg !739
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !740
  ret void, !dbg !741
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !742 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !743, !DIExpression(), !744)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !745, !DIExpression(), !746)
  %5 = load i32, ptr %4, align 4, !dbg !747
  %6 = load ptr, ptr %3, align 4, !dbg !748
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !749
  call void asm sideeffect "dmb ish \0Astr $0, $1\0Admb ish \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !750, !srcloc !751
  ret void, !dbg !752
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!125, !126, !127, !128, !129, !130, !131}
!llvm.ident = !{!132}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_val", scope: !2, file: !26, line: 49, type: !95, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !23, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/queue/bounded_mpmc_check_empty.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "43cfbe59d7427318501310d352f4747a")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 9, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "libvsync/include/vsync/queue/internal/bounded_ret.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7f91f7bb79cf6944507caf74a704b2fe")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "QUEUE_BOUNDED_OK", value: 0)
!10 = !DIEnumerator(name: "QUEUE_BOUNDED_FULL", value: 1)
!11 = !DIEnumerator(name: "QUEUE_BOUNDED_EMPTY", value: 2)
!12 = !DIEnumerator(name: "QUEUE_BOUNDED_AGAIN", value: 3)
!13 = !{!14, !18, !19}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 45, baseType: !16)
!15 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !17, line: 85, baseType: !7)
!17 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 51, baseType: !21)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !22, line: 18, baseType: !7)
!22 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!23 = !{!24, !31, !36, !42, !47, !52, !55, !60, !65, !70, !0, !93, !96, !98, !100, !105, !110, !115, !120}
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !26, line: 86, type: !27, isLocal: true, isDefinition: true)
!26 = !DIFile(filename: "libvsync/test/queue/bounded_mpmc_check_empty.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "43cfbe59d7427318501310d352f4747a")
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 120, elements: !29)
!28 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!29 = !{!30}
!30 = !DISubrange(count: 15)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !26, line: 86, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 416, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 52)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !26, line: 86, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 168, elements: !40)
!39 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !28)
!40 = !{!41}
!41 = !DISubrange(count: 21)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !26, line: 88, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 128, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 16)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !26, line: 128, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 144, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 18)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !26, line: 128, type: !54, isLocal: true, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 120, elements: !29)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(scope: null, file: !26, line: 130, type: !57, isLocal: true, isDefinition: true)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 112, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 14)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(scope: null, file: !26, line: 134, type: !62, isLocal: true, isDefinition: true)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 216, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 27)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(name: "g_buf", scope: !2, file: !26, line: 46, type: !67, isLocal: false, isDefinition: true)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 1280, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 40)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !26, line: 47, type: !72, isLocal: false, isDefinition: true)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_mpmc_t", file: !73, line: 40, baseType: !74)
!73 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_mpmc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0ec10f013cd01e09b89287774515690b")
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bounded_mpmc_s", file: !73, line: 31, size: 192, elements: !75)
!75 = !{!76, !87, !88, !89, !90, !92}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "phead", scope: !74, file: !73, line: 32, baseType: !77, size: 32, align: 32)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !78, line: 35, baseType: !79)
!78 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!79 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !78, line: 33, size: 32, align: 32, elements: !80)
!80 = !{!81}
!81 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !79, file: !78, line: 34, baseType: !82, size: 32)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 43, baseType: !83)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !84, line: 26, baseType: !85)
!84 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !86, line: 42, baseType: !7)
!86 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!87 = !DIDerivedType(tag: DW_TAG_member, name: "ptail", scope: !74, file: !73, line: 33, baseType: !77, size: 32, align: 32, offset: 32)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "chead", scope: !74, file: !73, line: 35, baseType: !77, size: 32, align: 32, offset: 64)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "ctail", scope: !74, file: !73, line: 36, baseType: !77, size: 32, align: 32, offset: 96)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !74, file: !73, line: 38, baseType: !91, size: 32, offset: 128)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !74, file: !73, line: 39, baseType: !82, size: 32, offset: 160)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(name: "g_ret", scope: !2, file: !26, line: 50, type: !95, isLocal: false, isDefinition: true)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 1280, elements: !68)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !26, line: 51, type: !77, isLocal: false, isDefinition: true)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(scope: null, file: !73, line: 52, type: !27, isLocal: true, isDefinition: true)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !73, line: 52, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 176, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 22)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !73, line: 52, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 392, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 49)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !73, line: 52, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 488, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 61)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !73, line: 53, type: !117, isLocal: true, isDefinition: true)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 152, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 19)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !73, line: 53, type: !122, isLocal: true, isDefinition: true)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 248, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 31)
!125 = !{i32 7, !"Dwarf Version", i32 5}
!126 = !{i32 2, !"Debug Info Version", i32 3}
!127 = !{i32 1, !"wchar_size", i32 4}
!128 = !{i32 1, !"min_enum_size", i32 4}
!129 = !{i32 8, !"PIC Level", i32 2}
!130 = !{i32 7, !"PIE Level", i32 2}
!131 = !{i32 7, !"frame-pointer", i32 2}
!132 = !{!"Debian clang version 19.1.7 (3+b1)"}
!133 = distinct !DISubprogram(name: "writer", scope: !26, file: !26, line: 54, type: !134, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !136)
!134 = !DISubroutineType(types: !135)
!135 = !{!18, !18}
!136 = !{}
!137 = !DILocalVariable(name: "arg", arg: 1, scope: !133, file: !26, line: 54, type: !18)
!138 = !DILocation(line: 54, column: 14, scope: !133)
!139 = !DILocalVariable(name: "tid", scope: !133, file: !26, line: 56, type: !14)
!140 = !DILocation(line: 56, column: 16, scope: !133)
!141 = !DILocation(line: 56, column: 34, scope: !133)
!142 = !DILocation(line: 56, column: 22, scope: !133)
!143 = !DILocalVariable(name: "xbo", scope: !133, file: !26, line: 58, type: !144)
!144 = !DIDerivedType(tag: DW_TAG_typedef, name: "xbo_t", file: !145, line: 49, baseType: !146)
!145 = !DIFile(filename: "libvsync/include/vsync/utils/xbo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "84aa17cfb54b01dfe80c8934c3eb1805")
!146 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "xbo_s", file: !145, line: 45, size: 128, elements: !147)
!147 = !{!148, !149, !150, !151}
!148 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !146, file: !145, line: 46, baseType: !82, size: 32)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !146, file: !145, line: 46, baseType: !82, size: 32, offset: 32)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "factor", scope: !146, file: !145, line: 47, baseType: !82, size: 32, offset: 64)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !146, file: !145, line: 48, baseType: !82, size: 32, offset: 96)
!152 = !DILocation(line: 58, column: 11, scope: !133)
!153 = !DILocation(line: 59, column: 5, scope: !133)
!154 = !DILocalVariable(name: "i", scope: !155, file: !26, line: 61, type: !20)
!155 = distinct !DILexicalBlock(scope: !133, file: !26, line: 61, column: 5)
!156 = !DILocation(line: 61, column: 18, scope: !155)
!157 = !DILocation(line: 61, column: 10, scope: !155)
!158 = !DILocation(line: 61, column: 25, scope: !159)
!159 = distinct !DILexicalBlock(scope: !155, file: !26, line: 61, column: 5)
!160 = !DILocation(line: 61, column: 27, scope: !159)
!161 = !DILocation(line: 61, column: 5, scope: !155)
!162 = !DILocalVariable(name: "idx", scope: !163, file: !26, line: 62, type: !20)
!163 = distinct !DILexicalBlock(scope: !159, file: !26, line: 61, column: 42)
!164 = !DILocation(line: 62, column: 17, scope: !163)
!165 = !DILocation(line: 62, column: 23, scope: !163)
!166 = !DILocation(line: 62, column: 27, scope: !163)
!167 = !DILocation(line: 62, column: 38, scope: !163)
!168 = !DILocation(line: 62, column: 36, scope: !163)
!169 = !DILocation(line: 63, column: 23, scope: !163)
!170 = !DILocation(line: 63, column: 27, scope: !163)
!171 = !DILocation(line: 63, column: 42, scope: !163)
!172 = !DILocation(line: 63, column: 40, scope: !163)
!173 = !DILocation(line: 63, column: 44, scope: !163)
!174 = !DILocation(line: 63, column: 15, scope: !163)
!175 = !DILocation(line: 63, column: 9, scope: !163)
!176 = !DILocation(line: 63, column: 21, scope: !163)
!177 = !DILocation(line: 64, column: 9, scope: !163)
!178 = !DILocation(line: 64, column: 50, scope: !163)
!179 = !DILocation(line: 64, column: 44, scope: !163)
!180 = !DILocation(line: 64, column: 16, scope: !163)
!181 = !DILocation(line: 64, column: 56, scope: !163)
!182 = !DILocation(line: 66, column: 13, scope: !183)
!183 = distinct !DILexicalBlock(scope: !163, file: !26, line: 64, column: 77)
!184 = distinct !{!184, !177, !185, !186}
!185 = !DILocation(line: 67, column: 9, scope: !163)
!186 = !{!"llvm.loop.mustprogress"}
!187 = !DILocation(line: 68, column: 9, scope: !163)
!188 = !DILocation(line: 69, column: 5, scope: !163)
!189 = !DILocation(line: 61, column: 38, scope: !159)
!190 = !DILocation(line: 61, column: 5, scope: !159)
!191 = distinct !{!191, !161, !192, !186}
!192 = !DILocation(line: 69, column: 5, scope: !155)
!193 = !DILocation(line: 70, column: 5, scope: !133)
!194 = distinct !DISubprogram(name: "xbo_init", scope: !145, file: !145, line: 65, type: !195, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!195 = !DISubroutineType(types: !196)
!196 = !{null, !197, !82, !82, !82}
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !144, size: 32)
!198 = !DILocalVariable(name: "xbo", arg: 1, scope: !194, file: !145, line: 65, type: !197)
!199 = !DILocation(line: 65, column: 17, scope: !194)
!200 = !DILocalVariable(name: "min", arg: 2, scope: !194, file: !145, line: 65, type: !82)
!201 = !DILocation(line: 65, column: 32, scope: !194)
!202 = !DILocalVariable(name: "max", arg: 3, scope: !194, file: !145, line: 65, type: !82)
!203 = !DILocation(line: 65, column: 47, scope: !194)
!204 = !DILocalVariable(name: "factor", arg: 4, scope: !194, file: !145, line: 65, type: !82)
!205 = !DILocation(line: 65, column: 62, scope: !194)
!206 = !DILocation(line: 68, column: 29, scope: !194)
!207 = !DILocation(line: 68, column: 16, scope: !194)
!208 = !DILocation(line: 68, column: 21, scope: !194)
!209 = !DILocation(line: 68, column: 27, scope: !194)
!210 = !DILocation(line: 68, column: 5, scope: !194)
!211 = !DILocation(line: 68, column: 10, scope: !194)
!212 = !DILocation(line: 68, column: 14, scope: !194)
!213 = !DILocation(line: 69, column: 29, scope: !194)
!214 = !DILocation(line: 69, column: 5, scope: !194)
!215 = !DILocation(line: 69, column: 10, scope: !194)
!216 = !DILocation(line: 69, column: 27, scope: !194)
!217 = !DILocation(line: 70, column: 29, scope: !194)
!218 = !DILocation(line: 70, column: 5, scope: !194)
!219 = !DILocation(line: 70, column: 10, scope: !194)
!220 = !DILocation(line: 70, column: 27, scope: !194)
!221 = !DILocation(line: 72, column: 1, scope: !194)
!222 = distinct !DISubprogram(name: "bounded_mpmc_enq", scope: !73, file: !73, line: 75, type: !223, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!223 = !DISubroutineType(types: !224)
!224 = !{!225, !226, !18}
!225 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_ret_t", file: !6, line: 14, baseType: !5)
!226 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 32)
!227 = !DILocalVariable(name: "q", arg: 1, scope: !222, file: !73, line: 75, type: !226)
!228 = !DILocation(line: 75, column: 34, scope: !222)
!229 = !DILocalVariable(name: "v", arg: 2, scope: !222, file: !73, line: 75, type: !18)
!230 = !DILocation(line: 75, column: 43, scope: !222)
!231 = !DILocalVariable(name: "curr", scope: !222, file: !73, line: 77, type: !82)
!232 = !DILocation(line: 77, column: 15, scope: !222)
!233 = !DILocalVariable(name: "next", scope: !222, file: !73, line: 77, type: !82)
!234 = !DILocation(line: 77, column: 21, scope: !222)
!235 = !DILocation(line: 80, column: 32, scope: !222)
!236 = !DILocation(line: 80, column: 35, scope: !222)
!237 = !DILocation(line: 80, column: 12, scope: !222)
!238 = !DILocation(line: 80, column: 10, scope: !222)
!239 = !DILocation(line: 81, column: 9, scope: !240)
!240 = distinct !DILexicalBlock(scope: !222, file: !73, line: 81, column: 9)
!241 = !DILocation(line: 81, column: 36, scope: !240)
!242 = !DILocation(line: 81, column: 39, scope: !240)
!243 = !DILocation(line: 81, column: 16, scope: !240)
!244 = !DILocation(line: 81, column: 14, scope: !240)
!245 = !DILocation(line: 81, column: 49, scope: !240)
!246 = !DILocation(line: 81, column: 52, scope: !240)
!247 = !DILocation(line: 81, column: 46, scope: !240)
!248 = !DILocation(line: 81, column: 9, scope: !222)
!249 = !DILocation(line: 82, column: 9, scope: !250)
!250 = distinct !DILexicalBlock(scope: !240, file: !73, line: 81, column: 58)
!251 = !DILocation(line: 84, column: 12, scope: !222)
!252 = !DILocation(line: 84, column: 17, scope: !222)
!253 = !DILocation(line: 84, column: 10, scope: !222)
!254 = !DILocation(line: 85, column: 32, scope: !255)
!255 = distinct !DILexicalBlock(scope: !222, file: !73, line: 85, column: 9)
!256 = !DILocation(line: 85, column: 35, scope: !255)
!257 = !DILocation(line: 85, column: 42, scope: !255)
!258 = !DILocation(line: 85, column: 48, scope: !255)
!259 = !DILocation(line: 85, column: 9, scope: !255)
!260 = !DILocation(line: 85, column: 57, scope: !255)
!261 = !DILocation(line: 85, column: 54, scope: !255)
!262 = !DILocation(line: 85, column: 9, scope: !222)
!263 = !DILocation(line: 86, column: 9, scope: !264)
!264 = distinct !DILexicalBlock(scope: !255, file: !73, line: 85, column: 63)
!265 = !DILocation(line: 89, column: 30, scope: !222)
!266 = !DILocation(line: 89, column: 5, scope: !222)
!267 = !DILocation(line: 89, column: 8, scope: !222)
!268 = !DILocation(line: 89, column: 12, scope: !222)
!269 = !DILocation(line: 89, column: 19, scope: !222)
!270 = !DILocation(line: 89, column: 22, scope: !222)
!271 = !DILocation(line: 89, column: 17, scope: !222)
!272 = !DILocation(line: 89, column: 28, scope: !222)
!273 = !DILocation(line: 92, column: 29, scope: !222)
!274 = !DILocation(line: 92, column: 32, scope: !222)
!275 = !DILocation(line: 92, column: 39, scope: !222)
!276 = !DILocation(line: 92, column: 5, scope: !222)
!277 = !DILocation(line: 93, column: 26, scope: !222)
!278 = !DILocation(line: 93, column: 29, scope: !222)
!279 = !DILocation(line: 93, column: 36, scope: !222)
!280 = !DILocation(line: 93, column: 5, scope: !222)
!281 = !DILocation(line: 95, column: 5, scope: !222)
!282 = !DILocation(line: 96, column: 1, scope: !222)
!283 = distinct !DISubprogram(name: "verification_ignore", scope: !284, file: !284, line: 118, type: !285, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!284 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7b349c248d8aa7b62da053a39a09a5cc")
!285 = !DISubroutineType(types: !286)
!286 = !{null}
!287 = !DILocation(line: 120, column: 1, scope: !283)
!288 = distinct !DISubprogram(name: "xbo_reset", scope: !145, file: !145, line: 106, type: !289, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!289 = !DISubroutineType(types: !290)
!290 = !{null, !197}
!291 = !DILocalVariable(name: "xbo", arg: 1, scope: !288, file: !145, line: 106, type: !197)
!292 = !DILocation(line: 106, column: 18, scope: !288)
!293 = !DILocation(line: 109, column: 18, scope: !288)
!294 = !DILocation(line: 109, column: 23, scope: !288)
!295 = !DILocation(line: 109, column: 5, scope: !288)
!296 = !DILocation(line: 109, column: 10, scope: !288)
!297 = !DILocation(line: 109, column: 16, scope: !288)
!298 = !DILocation(line: 111, column: 1, scope: !288)
!299 = distinct !DISubprogram(name: "reader", scope: !26, file: !26, line: 74, type: !134, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !136)
!300 = !DILocalVariable(name: "arg", arg: 1, scope: !299, file: !26, line: 74, type: !18)
!301 = !DILocation(line: 74, column: 14, scope: !299)
!302 = !DILocalVariable(name: "tid", scope: !299, file: !26, line: 76, type: !14)
!303 = !DILocation(line: 76, column: 16, scope: !299)
!304 = !DILocation(line: 76, column: 34, scope: !299)
!305 = !DILocation(line: 76, column: 22, scope: !299)
!306 = !DILocation(line: 77, column: 5, scope: !299)
!307 = !DILocation(line: 77, column: 5, scope: !308)
!308 = distinct !DILexicalBlock(scope: !299, file: !26, line: 77, column: 5)
!309 = !DILocation(line: 77, column: 5, scope: !310)
!310 = distinct !DILexicalBlock(scope: !308, file: !26, line: 77, column: 5)
!311 = !DILocation(line: 77, column: 5, scope: !312)
!312 = distinct !DILexicalBlock(scope: !310, file: !26, line: 77, column: 5)
!313 = !DILocalVariable(name: "xbo", scope: !299, file: !26, line: 79, type: !144)
!314 = !DILocation(line: 79, column: 11, scope: !299)
!315 = !DILocation(line: 80, column: 5, scope: !299)
!316 = !DILocation(line: 82, column: 5, scope: !299)
!317 = !DILocalVariable(name: "r", scope: !318, file: !26, line: 83, type: !18)
!318 = distinct !DILexicalBlock(scope: !299, file: !26, line: 82, column: 8)
!319 = !DILocation(line: 83, column: 15, scope: !318)
!320 = !DILocation(line: 84, column: 13, scope: !321)
!321 = distinct !DILexicalBlock(scope: !318, file: !26, line: 84, column: 13)
!322 = !DILocation(line: 84, column: 44, scope: !321)
!323 = !DILocation(line: 84, column: 13, scope: !318)
!324 = !DILocalVariable(name: "idx", scope: !325, file: !26, line: 85, type: !82)
!325 = distinct !DILexicalBlock(scope: !321, file: !26, line: 84, column: 65)
!326 = !DILocation(line: 85, column: 23, scope: !325)
!327 = !DILocation(line: 85, column: 29, scope: !325)
!328 = !DILocation(line: 86, column: 13, scope: !329)
!329 = distinct !DILexicalBlock(scope: !330, file: !26, line: 86, column: 13)
!330 = distinct !DILexicalBlock(scope: !325, file: !26, line: 86, column: 13)
!331 = !DILocation(line: 86, column: 13, scope: !330)
!332 = !DILocation(line: 87, column: 38, scope: !325)
!333 = !DILocation(line: 87, column: 26, scope: !325)
!334 = !DILocation(line: 87, column: 19, scope: !325)
!335 = !DILocation(line: 87, column: 13, scope: !325)
!336 = !DILocation(line: 87, column: 24, scope: !325)
!337 = !DILocation(line: 88, column: 13, scope: !338)
!338 = distinct !DILexicalBlock(scope: !339, file: !26, line: 88, column: 13)
!339 = distinct !DILexicalBlock(scope: !325, file: !26, line: 88, column: 13)
!340 = !DILocation(line: 88, column: 13, scope: !339)
!341 = !DILocation(line: 89, column: 9, scope: !325)
!342 = !DILocation(line: 91, column: 13, scope: !343)
!343 = distinct !DILexicalBlock(scope: !321, file: !26, line: 89, column: 16)
!344 = !DILocation(line: 93, column: 9, scope: !318)
!345 = !DILocation(line: 94, column: 5, scope: !318)
!346 = !DILocation(line: 94, column: 14, scope: !299)
!347 = !DILocation(line: 94, column: 42, scope: !299)
!348 = distinct !{!348, !316, !349, !186}
!349 = !DILocation(line: 94, column: 57, scope: !299)
!350 = !DILocation(line: 96, column: 5, scope: !299)
!351 = distinct !DISubprogram(name: "bounded_mpmc_deq", scope: !73, file: !73, line: 111, type: !352, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!352 = !DISubroutineType(types: !353)
!353 = !{!225, !226, !91}
!354 = !DILocalVariable(name: "q", arg: 1, scope: !351, file: !73, line: 111, type: !226)
!355 = !DILocation(line: 111, column: 34, scope: !351)
!356 = !DILocalVariable(name: "v", arg: 2, scope: !351, file: !73, line: 111, type: !91)
!357 = !DILocation(line: 111, column: 44, scope: !351)
!358 = !DILocalVariable(name: "curr", scope: !351, file: !73, line: 113, type: !82)
!359 = !DILocation(line: 113, column: 15, scope: !351)
!360 = !DILocalVariable(name: "next", scope: !351, file: !73, line: 113, type: !82)
!361 = !DILocation(line: 113, column: 21, scope: !351)
!362 = !DILocation(line: 116, column: 32, scope: !351)
!363 = !DILocation(line: 116, column: 35, scope: !351)
!364 = !DILocation(line: 116, column: 12, scope: !351)
!365 = !DILocation(line: 116, column: 10, scope: !351)
!366 = !DILocation(line: 117, column: 12, scope: !351)
!367 = !DILocation(line: 117, column: 17, scope: !351)
!368 = !DILocation(line: 117, column: 10, scope: !351)
!369 = !DILocation(line: 118, column: 9, scope: !370)
!370 = distinct !DILexicalBlock(scope: !351, file: !73, line: 118, column: 9)
!371 = !DILocation(line: 118, column: 37, scope: !370)
!372 = !DILocation(line: 118, column: 40, scope: !370)
!373 = !DILocation(line: 118, column: 17, scope: !370)
!374 = !DILocation(line: 118, column: 14, scope: !370)
!375 = !DILocation(line: 118, column: 9, scope: !351)
!376 = !DILocation(line: 119, column: 9, scope: !377)
!377 = distinct !DILexicalBlock(scope: !370, file: !73, line: 118, column: 48)
!378 = !DILocation(line: 121, column: 32, scope: !379)
!379 = distinct !DILexicalBlock(scope: !351, file: !73, line: 121, column: 9)
!380 = !DILocation(line: 121, column: 35, scope: !379)
!381 = !DILocation(line: 121, column: 42, scope: !379)
!382 = !DILocation(line: 121, column: 48, scope: !379)
!383 = !DILocation(line: 121, column: 9, scope: !379)
!384 = !DILocation(line: 121, column: 57, scope: !379)
!385 = !DILocation(line: 121, column: 54, scope: !379)
!386 = !DILocation(line: 121, column: 9, scope: !351)
!387 = !DILocation(line: 122, column: 9, scope: !388)
!388 = distinct !DILexicalBlock(scope: !379, file: !73, line: 121, column: 63)
!389 = !DILocation(line: 125, column: 10, scope: !351)
!390 = !DILocation(line: 125, column: 13, scope: !351)
!391 = !DILocation(line: 125, column: 17, scope: !351)
!392 = !DILocation(line: 125, column: 24, scope: !351)
!393 = !DILocation(line: 125, column: 27, scope: !351)
!394 = !DILocation(line: 125, column: 22, scope: !351)
!395 = !DILocation(line: 125, column: 6, scope: !351)
!396 = !DILocation(line: 125, column: 8, scope: !351)
!397 = !DILocation(line: 128, column: 29, scope: !351)
!398 = !DILocation(line: 128, column: 32, scope: !351)
!399 = !DILocation(line: 128, column: 39, scope: !351)
!400 = !DILocation(line: 128, column: 5, scope: !351)
!401 = !DILocation(line: 129, column: 26, scope: !351)
!402 = !DILocation(line: 129, column: 29, scope: !351)
!403 = !DILocation(line: 129, column: 36, scope: !351)
!404 = !DILocation(line: 129, column: 5, scope: !351)
!405 = !DILocation(line: 131, column: 5, scope: !351)
!406 = !DILocation(line: 132, column: 1, scope: !351)
!407 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !408, file: !408, line: 2517, type: !409, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!408 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!409 = !DISubroutineType(types: !410)
!410 = !{!82, !411}
!411 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!412 = !DILocalVariable(name: "a", arg: 1, scope: !407, file: !408, line: 2517, type: !411)
!413 = !DILocation(line: 2517, column: 36, scope: !407)
!414 = !DILocation(line: 2519, column: 34, scope: !407)
!415 = !DILocation(line: 2519, column: 12, scope: !407)
!416 = !DILocation(line: 2519, column: 5, scope: !407)
!417 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !418, file: !418, line: 111, type: !419, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!418 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!419 = !DISubroutineType(types: !420)
!420 = !{!82, !421}
!421 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !422, size: 32)
!422 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !77)
!423 = !DILocalVariable(name: "a", arg: 1, scope: !417, file: !418, line: 111, type: !421)
!424 = !DILocation(line: 111, column: 39, scope: !417)
!425 = !DILocalVariable(name: "val", scope: !417, file: !418, line: 113, type: !82)
!426 = !DILocation(line: 113, column: 15, scope: !417)
!427 = !DILocation(line: 118, column: 19, scope: !417)
!428 = !DILocation(line: 118, column: 22, scope: !417)
!429 = !DILocation(line: 114, column: 5, scope: !417)
!430 = !{i64 651175, i64 651204}
!431 = !DILocation(line: 120, column: 12, scope: !417)
!432 = !DILocation(line: 120, column: 5, scope: !417)
!433 = distinct !DISubprogram(name: "main", scope: !26, file: !26, line: 100, type: !434, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !136)
!434 = !DISubroutineType(types: !435)
!435 = !{!436}
!436 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!437 = !DILocation(line: 102, column: 5, scope: !433)
!438 = !DILocalVariable(name: "t", scope: !433, file: !26, line: 104, type: !439)
!439 = !DICompositeType(tag: DW_TAG_array_type, baseType: !440, size: 128, elements: !443)
!440 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !441, line: 27, baseType: !442)
!441 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!442 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!443 = !{!444}
!444 = !DISubrange(count: 4)
!445 = !DILocation(line: 104, column: 15, scope: !433)
!446 = !DILocalVariable(name: "i", scope: !447, file: !26, line: 106, type: !14)
!447 = distinct !DILexicalBlock(scope: !433, file: !26, line: 106, column: 5)
!448 = !DILocation(line: 106, column: 21, scope: !447)
!449 = !DILocation(line: 106, column: 10, scope: !447)
!450 = !DILocation(line: 106, column: 28, scope: !451)
!451 = distinct !DILexicalBlock(scope: !447, file: !26, line: 106, column: 5)
!452 = !DILocation(line: 106, column: 30, scope: !451)
!453 = !DILocation(line: 106, column: 5, scope: !447)
!454 = !DILocation(line: 107, column: 33, scope: !455)
!455 = distinct !DILexicalBlock(scope: !451, file: !26, line: 106, column: 47)
!456 = !DILocation(line: 107, column: 31, scope: !455)
!457 = !DILocation(line: 107, column: 56, scope: !455)
!458 = !DILocation(line: 107, column: 48, scope: !455)
!459 = !DILocation(line: 107, column: 15, scope: !455)
!460 = !DILocation(line: 108, column: 5, scope: !455)
!461 = !DILocation(line: 106, column: 43, scope: !451)
!462 = !DILocation(line: 106, column: 5, scope: !451)
!463 = distinct !{!463, !453, !464, !186}
!464 = !DILocation(line: 108, column: 5, scope: !447)
!465 = !DILocalVariable(name: "i", scope: !466, file: !26, line: 109, type: !14)
!466 = distinct !DILexicalBlock(scope: !433, file: !26, line: 109, column: 5)
!467 = !DILocation(line: 109, column: 21, scope: !466)
!468 = !DILocation(line: 109, column: 10, scope: !466)
!469 = !DILocation(line: 109, column: 28, scope: !470)
!470 = distinct !DILexicalBlock(scope: !466, file: !26, line: 109, column: 5)
!471 = !DILocation(line: 109, column: 30, scope: !470)
!472 = !DILocation(line: 109, column: 5, scope: !466)
!473 = !DILocation(line: 110, column: 44, scope: !474)
!474 = distinct !DILexicalBlock(scope: !470, file: !26, line: 109, column: 47)
!475 = !DILocation(line: 110, column: 42, scope: !474)
!476 = !DILocation(line: 110, column: 31, scope: !474)
!477 = !DILocation(line: 110, column: 67, scope: !474)
!478 = !DILocation(line: 110, column: 59, scope: !474)
!479 = !DILocation(line: 110, column: 15, scope: !474)
!480 = !DILocation(line: 111, column: 5, scope: !474)
!481 = !DILocation(line: 109, column: 43, scope: !470)
!482 = !DILocation(line: 109, column: 5, scope: !470)
!483 = distinct !{!483, !472, !484, !186}
!484 = !DILocation(line: 111, column: 5, scope: !466)
!485 = !DILocalVariable(name: "i", scope: !486, file: !26, line: 113, type: !14)
!486 = distinct !DILexicalBlock(scope: !433, file: !26, line: 113, column: 5)
!487 = !DILocation(line: 113, column: 21, scope: !486)
!488 = !DILocation(line: 113, column: 10, scope: !486)
!489 = !DILocation(line: 113, column: 28, scope: !490)
!490 = distinct !DILexicalBlock(scope: !486, file: !26, line: 113, column: 5)
!491 = !DILocation(line: 113, column: 30, scope: !490)
!492 = !DILocation(line: 113, column: 5, scope: !486)
!493 = !DILocation(line: 114, column: 30, scope: !494)
!494 = distinct !DILexicalBlock(scope: !490, file: !26, line: 113, column: 47)
!495 = !DILocation(line: 114, column: 28, scope: !494)
!496 = !DILocation(line: 114, column: 15, scope: !494)
!497 = !DILocation(line: 115, column: 5, scope: !494)
!498 = !DILocation(line: 113, column: 43, scope: !490)
!499 = !DILocation(line: 113, column: 5, scope: !490)
!500 = distinct !{!500, !492, !501, !186}
!501 = !DILocation(line: 115, column: 5, scope: !486)
!502 = !DILocalVariable(name: "found", scope: !433, file: !26, line: 118, type: !436)
!503 = !DILocation(line: 118, column: 9, scope: !433)
!504 = !DILocalVariable(name: "i", scope: !505, file: !26, line: 119, type: !436)
!505 = distinct !DILexicalBlock(scope: !433, file: !26, line: 119, column: 5)
!506 = !DILocation(line: 119, column: 14, scope: !505)
!507 = !DILocation(line: 119, column: 10, scope: !505)
!508 = !DILocation(line: 119, column: 21, scope: !509)
!509 = distinct !DILexicalBlock(scope: !505, file: !26, line: 119, column: 5)
!510 = !DILocation(line: 119, column: 23, scope: !509)
!511 = !DILocation(line: 119, column: 5, scope: !505)
!512 = !DILocalVariable(name: "j", scope: !513, file: !26, line: 120, type: !436)
!513 = distinct !DILexicalBlock(scope: !514, file: !26, line: 120, column: 9)
!514 = distinct !DILexicalBlock(scope: !509, file: !26, line: 119, column: 44)
!515 = !DILocation(line: 120, column: 18, scope: !513)
!516 = !DILocation(line: 120, column: 14, scope: !513)
!517 = !DILocation(line: 120, column: 25, scope: !518)
!518 = distinct !DILexicalBlock(scope: !513, file: !26, line: 120, column: 9)
!519 = !DILocation(line: 120, column: 27, scope: !518)
!520 = !DILocation(line: 120, column: 9, scope: !513)
!521 = !DILocation(line: 121, column: 23, scope: !522)
!522 = distinct !DILexicalBlock(scope: !523, file: !26, line: 121, column: 17)
!523 = distinct !DILexicalBlock(scope: !518, file: !26, line: 120, column: 48)
!524 = !DILocation(line: 121, column: 17, scope: !522)
!525 = !DILocation(line: 121, column: 35, scope: !522)
!526 = !DILocation(line: 121, column: 29, scope: !522)
!527 = !DILocation(line: 121, column: 26, scope: !522)
!528 = !DILocation(line: 121, column: 17, scope: !523)
!529 = !DILocation(line: 122, column: 23, scope: !530)
!530 = distinct !DILexicalBlock(scope: !522, file: !26, line: 121, column: 39)
!531 = !DILocation(line: 122, column: 17, scope: !530)
!532 = !DILocation(line: 122, column: 26, scope: !530)
!533 = !DILocation(line: 123, column: 22, scope: !530)
!534 = !DILocation(line: 124, column: 17, scope: !530)
!535 = !DILocation(line: 126, column: 9, scope: !523)
!536 = !DILocation(line: 120, column: 44, scope: !518)
!537 = !DILocation(line: 120, column: 9, scope: !518)
!538 = distinct !{!538, !520, !539, !186}
!539 = !DILocation(line: 126, column: 9, scope: !513)
!540 = !DILocation(line: 127, column: 5, scope: !514)
!541 = !DILocation(line: 119, column: 40, scope: !509)
!542 = !DILocation(line: 119, column: 5, scope: !509)
!543 = distinct !{!543, !511, !544, !186}
!544 = !DILocation(line: 127, column: 5, scope: !505)
!545 = !DILocation(line: 128, column: 5, scope: !546)
!546 = distinct !DILexicalBlock(scope: !547, file: !26, line: 128, column: 5)
!547 = distinct !DILexicalBlock(scope: !433, file: !26, line: 128, column: 5)
!548 = !DILocation(line: 128, column: 5, scope: !547)
!549 = !DILocalVariable(name: "x", scope: !433, file: !26, line: 129, type: !82)
!550 = !DILocation(line: 129, column: 15, scope: !433)
!551 = !DILocation(line: 129, column: 19, scope: !433)
!552 = !DILocation(line: 130, column: 5, scope: !553)
!553 = distinct !DILexicalBlock(scope: !554, file: !26, line: 130, column: 5)
!554 = distinct !DILexicalBlock(scope: !433, file: !26, line: 130, column: 5)
!555 = !DILocation(line: 130, column: 5, scope: !554)
!556 = !DILocalVariable(name: "r", scope: !433, file: !26, line: 132, type: !18)
!557 = !DILocation(line: 132, column: 11, scope: !433)
!558 = !DILocalVariable(name: "ret", scope: !433, file: !26, line: 133, type: !225)
!559 = !DILocation(line: 133, column: 19, scope: !433)
!560 = !DILocation(line: 133, column: 25, scope: !433)
!561 = !DILocation(line: 134, column: 5, scope: !562)
!562 = distinct !DILexicalBlock(scope: !563, file: !26, line: 134, column: 5)
!563 = distinct !DILexicalBlock(scope: !433, file: !26, line: 134, column: 5)
!564 = !DILocation(line: 134, column: 5, scope: !563)
!565 = !DILocation(line: 136, column: 5, scope: !433)
!566 = !DILocation(line: 136, column: 5, scope: !567)
!567 = distinct !DILexicalBlock(scope: !433, file: !26, line: 136, column: 5)
!568 = !DILocation(line: 136, column: 5, scope: !569)
!569 = distinct !DILexicalBlock(scope: !567, file: !26, line: 136, column: 5)
!570 = !DILocation(line: 136, column: 5, scope: !571)
!571 = distinct !DILexicalBlock(scope: !569, file: !26, line: 136, column: 5)
!572 = !DILocation(line: 136, column: 5, scope: !573)
!573 = distinct !DILexicalBlock(scope: !571, file: !26, line: 136, column: 5)
!574 = !DILocation(line: 136, column: 5, scope: !575)
!575 = distinct !DILexicalBlock(scope: !573, file: !26, line: 136, column: 5)
!576 = !DILocation(line: 138, column: 5, scope: !433)
!577 = distinct !DISubprogram(name: "bounded_mpmc_init", scope: !73, file: !73, line: 50, type: !578, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!578 = !DISubroutineType(types: !579)
!579 = !{null, !226, !91, !82}
!580 = !DILocalVariable(name: "q", arg: 1, scope: !577, file: !73, line: 50, type: !226)
!581 = !DILocation(line: 50, column: 35, scope: !577)
!582 = !DILocalVariable(name: "b", arg: 2, scope: !577, file: !73, line: 50, type: !91)
!583 = !DILocation(line: 50, column: 45, scope: !577)
!584 = !DILocalVariable(name: "s", arg: 3, scope: !577, file: !73, line: 50, type: !82)
!585 = !DILocation(line: 50, column: 58, scope: !577)
!586 = !DILocation(line: 52, column: 5, scope: !587)
!587 = distinct !DILexicalBlock(scope: !588, file: !73, line: 52, column: 5)
!588 = distinct !DILexicalBlock(scope: !577, file: !73, line: 52, column: 5)
!589 = !DILocation(line: 52, column: 5, scope: !588)
!590 = !DILocation(line: 53, column: 5, scope: !591)
!591 = distinct !DILexicalBlock(scope: !592, file: !73, line: 53, column: 5)
!592 = distinct !DILexicalBlock(scope: !577, file: !73, line: 53, column: 5)
!593 = !DILocation(line: 53, column: 5, scope: !592)
!594 = !DILocation(line: 55, column: 15, scope: !577)
!595 = !DILocation(line: 55, column: 5, scope: !577)
!596 = !DILocation(line: 55, column: 8, scope: !577)
!597 = !DILocation(line: 55, column: 13, scope: !577)
!598 = !DILocation(line: 56, column: 15, scope: !577)
!599 = !DILocation(line: 56, column: 5, scope: !577)
!600 = !DILocation(line: 56, column: 8, scope: !577)
!601 = !DILocation(line: 56, column: 13, scope: !577)
!602 = !DILocation(line: 57, column: 21, scope: !577)
!603 = !DILocation(line: 57, column: 24, scope: !577)
!604 = !DILocation(line: 57, column: 5, scope: !577)
!605 = !DILocation(line: 58, column: 21, scope: !577)
!606 = !DILocation(line: 58, column: 24, scope: !577)
!607 = !DILocation(line: 58, column: 5, scope: !577)
!608 = !DILocation(line: 59, column: 21, scope: !577)
!609 = !DILocation(line: 59, column: 24, scope: !577)
!610 = !DILocation(line: 59, column: 5, scope: !577)
!611 = !DILocation(line: 60, column: 21, scope: !577)
!612 = !DILocation(line: 60, column: 24, scope: !577)
!613 = !DILocation(line: 60, column: 5, scope: !577)
!614 = !DILocation(line: 61, column: 1, scope: !577)
!615 = distinct !DISubprogram(name: "vatomic32_read", scope: !418, file: !418, line: 75, type: !419, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!616 = !DILocalVariable(name: "a", arg: 1, scope: !615, file: !418, line: 75, type: !421)
!617 = !DILocation(line: 75, column: 35, scope: !615)
!618 = !DILocalVariable(name: "val", scope: !615, file: !418, line: 77, type: !82)
!619 = !DILocation(line: 77, column: 15, scope: !615)
!620 = !DILocation(line: 82, column: 19, scope: !615)
!621 = !DILocation(line: 82, column: 22, scope: !615)
!622 = !DILocation(line: 78, column: 5, scope: !615)
!623 = !{i64 650189, i64 650218}
!624 = !DILocation(line: 84, column: 12, scope: !615)
!625 = !DILocation(line: 84, column: 5, scope: !615)
!626 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !418, file: !418, line: 93, type: !419, scopeLine: 94, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!627 = !DILocalVariable(name: "a", arg: 1, scope: !626, file: !418, line: 93, type: !421)
!628 = !DILocation(line: 93, column: 39, scope: !626)
!629 = !DILocalVariable(name: "val", scope: !626, file: !418, line: 95, type: !82)
!630 = !DILocation(line: 95, column: 15, scope: !626)
!631 = !DILocation(line: 100, column: 19, scope: !626)
!632 = !DILocation(line: 100, column: 22, scope: !626)
!633 = !DILocation(line: 96, column: 5, scope: !626)
!634 = !{i64 650682, i64 650711}
!635 = !DILocation(line: 102, column: 12, scope: !626)
!636 = !DILocation(line: 102, column: 5, scope: !626)
!637 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rel", scope: !418, file: !418, line: 750, type: !638, scopeLine: 751, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!638 = !DISubroutineType(types: !639)
!639 = !{!82, !411, !82, !82}
!640 = !DILocalVariable(name: "a", arg: 1, scope: !637, file: !418, line: 750, type: !411)
!641 = !DILocation(line: 750, column: 36, scope: !637)
!642 = !DILocalVariable(name: "e", arg: 2, scope: !637, file: !418, line: 750, type: !82)
!643 = !DILocation(line: 750, column: 49, scope: !637)
!644 = !DILocalVariable(name: "v", arg: 3, scope: !637, file: !418, line: 750, type: !82)
!645 = !DILocation(line: 750, column: 62, scope: !637)
!646 = !DILocalVariable(name: "old", scope: !637, file: !418, line: 752, type: !82)
!647 = !DILocation(line: 752, column: 15, scope: !637)
!648 = !DILocalVariable(name: "tmp", scope: !637, file: !418, line: 753, type: !82)
!649 = !DILocation(line: 753, column: 15, scope: !637)
!650 = !DILocation(line: 766, column: 22, scope: !637)
!651 = !DILocation(line: 766, column: 37, scope: !637)
!652 = !DILocation(line: 766, column: 49, scope: !637)
!653 = !DILocation(line: 766, column: 52, scope: !637)
!654 = !DILocation(line: 754, column: 5, scope: !637)
!655 = !{i64 669259, i64 669281, i64 669296, i64 669328, i64 669361, i64 669380, i64 669420, i64 669448, i64 669467, i64 669482}
!656 = !DILocation(line: 768, column: 12, scope: !637)
!657 = !DILocation(line: 768, column: 5, scope: !637)
!658 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !408, file: !408, line: 4390, type: !659, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!659 = !DISubroutineType(types: !660)
!660 = !{!82, !421, !82}
!661 = !DILocalVariable(name: "a", arg: 1, scope: !658, file: !408, line: 4390, type: !421)
!662 = !DILocation(line: 4390, column: 43, scope: !658)
!663 = !DILocalVariable(name: "c", arg: 2, scope: !658, file: !408, line: 4390, type: !82)
!664 = !DILocation(line: 4390, column: 56, scope: !658)
!665 = !DILocalVariable(name: "ret", scope: !658, file: !408, line: 4392, type: !82)
!666 = !DILocation(line: 4392, column: 15, scope: !658)
!667 = !DILocation(line: 4392, column: 21, scope: !658)
!668 = !DILocalVariable(name: "o", scope: !658, file: !408, line: 4393, type: !82)
!669 = !DILocation(line: 4393, column: 15, scope: !658)
!670 = !DILocation(line: 4394, column: 5, scope: !658)
!671 = !DILocation(line: 4395, column: 9, scope: !672)
!672 = distinct !DILexicalBlock(scope: !658, file: !408, line: 4394, column: 52)
!673 = !{i64 2148429142}
!674 = !DILocation(line: 4396, column: 15, scope: !672)
!675 = !DILocation(line: 4396, column: 13, scope: !672)
!676 = distinct !{!676, !670, !677, !186}
!677 = !DILocation(line: 4397, column: 5, scope: !658)
!678 = !DILocation(line: 4398, column: 12, scope: !658)
!679 = !DILocation(line: 4398, column: 5, scope: !658)
!680 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !418, file: !418, line: 254, type: !681, scopeLine: 255, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!681 = !DISubroutineType(types: !682)
!682 = !{null, !411, !82}
!683 = !DILocalVariable(name: "a", arg: 1, scope: !680, file: !418, line: 254, type: !411)
!684 = !DILocation(line: 254, column: 34, scope: !680)
!685 = !DILocalVariable(name: "v", arg: 2, scope: !680, file: !418, line: 254, type: !82)
!686 = !DILocation(line: 254, column: 47, scope: !680)
!687 = !DILocation(line: 261, column: 19, scope: !680)
!688 = !DILocation(line: 261, column: 31, scope: !680)
!689 = !DILocation(line: 261, column: 34, scope: !680)
!690 = !DILocation(line: 256, column: 5, scope: !680)
!691 = !{i64 655029, i64 655051, i64 655078}
!692 = !DILocation(line: 263, column: 1, scope: !680)
!693 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !408, file: !408, line: 4407, type: !659, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!694 = !DILocalVariable(name: "a", arg: 1, scope: !693, file: !408, line: 4407, type: !421)
!695 = !DILocation(line: 4407, column: 43, scope: !693)
!696 = !DILocalVariable(name: "c", arg: 2, scope: !693, file: !408, line: 4407, type: !82)
!697 = !DILocation(line: 4407, column: 56, scope: !693)
!698 = !DILocalVariable(name: "ret", scope: !693, file: !408, line: 4409, type: !82)
!699 = !DILocation(line: 4409, column: 15, scope: !693)
!700 = !DILocation(line: 4409, column: 21, scope: !693)
!701 = !DILocalVariable(name: "o", scope: !693, file: !408, line: 4410, type: !82)
!702 = !DILocation(line: 4410, column: 15, scope: !693)
!703 = !DILocation(line: 4411, column: 5, scope: !693)
!704 = !DILocation(line: 4412, column: 9, scope: !705)
!705 = distinct !DILexicalBlock(scope: !693, file: !408, line: 4411, column: 52)
!706 = !{i64 2148429227}
!707 = !DILocation(line: 4413, column: 15, scope: !705)
!708 = !DILocation(line: 4413, column: 13, scope: !705)
!709 = distinct !{!709, !703, !710, !186}
!710 = !DILocation(line: 4414, column: 5, scope: !693)
!711 = !DILocation(line: 4415, column: 12, scope: !693)
!712 = !DILocation(line: 4415, column: 5, scope: !693)
!713 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !418, file: !418, line: 1510, type: !714, scopeLine: 1511, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!714 = !DISubroutineType(types: !715)
!715 = !{!82, !411, !82}
!716 = !DILocalVariable(name: "a", arg: 1, scope: !713, file: !418, line: 1510, type: !411)
!717 = !DILocation(line: 1510, column: 36, scope: !713)
!718 = !DILocalVariable(name: "v", arg: 2, scope: !713, file: !418, line: 1510, type: !82)
!719 = !DILocation(line: 1510, column: 49, scope: !713)
!720 = !DILocalVariable(name: "oldv", scope: !713, file: !418, line: 1512, type: !82)
!721 = !DILocation(line: 1512, column: 15, scope: !713)
!722 = !DILocalVariable(name: "newv", scope: !713, file: !418, line: 1513, type: !82)
!723 = !DILocation(line: 1513, column: 15, scope: !713)
!724 = !DILocalVariable(name: "tmp", scope: !713, file: !418, line: 1514, type: !82)
!725 = !DILocation(line: 1514, column: 15, scope: !713)
!726 = !DILocation(line: 1525, column: 19, scope: !713)
!727 = !DILocation(line: 1525, column: 31, scope: !713)
!728 = !DILocation(line: 1525, column: 34, scope: !713)
!729 = !DILocation(line: 1515, column: 5, scope: !713)
!730 = !{i64 691146, i64 691161, i64 691176, i64 691208, i64 691247, i64 691287, i64 691314, i64 691333}
!731 = !DILocation(line: 1528, column: 12, scope: !713)
!732 = !DILocation(line: 1528, column: 5, scope: !713)
!733 = distinct !DISubprogram(name: "vatomic32_init", scope: !408, file: !408, line: 4190, type: !681, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!734 = !DILocalVariable(name: "a", arg: 1, scope: !733, file: !408, line: 4190, type: !411)
!735 = !DILocation(line: 4190, column: 29, scope: !733)
!736 = !DILocalVariable(name: "v", arg: 2, scope: !733, file: !408, line: 4190, type: !82)
!737 = !DILocation(line: 4190, column: 42, scope: !733)
!738 = !DILocation(line: 4192, column: 21, scope: !733)
!739 = !DILocation(line: 4192, column: 24, scope: !733)
!740 = !DILocation(line: 4192, column: 5, scope: !733)
!741 = !DILocation(line: 4193, column: 1, scope: !733)
!742 = distinct !DISubprogram(name: "vatomic32_write", scope: !418, file: !418, line: 237, type: !681, scopeLine: 238, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !136)
!743 = !DILocalVariable(name: "a", arg: 1, scope: !742, file: !418, line: 237, type: !411)
!744 = !DILocation(line: 237, column: 30, scope: !742)
!745 = !DILocalVariable(name: "v", arg: 2, scope: !742, file: !418, line: 237, type: !82)
!746 = !DILocation(line: 237, column: 43, scope: !742)
!747 = !DILocation(line: 244, column: 19, scope: !742)
!748 = !DILocation(line: 244, column: 31, scope: !742)
!749 = !DILocation(line: 244, column: 34, scope: !742)
!750 = !DILocation(line: 239, column: 5, scope: !742)
!751 = !{i64 654547, i64 654569, i64 654596}
!752 = !DILocation(line: 246, column: 1, scope: !742)
