; ModuleID = '/opt/libvsync/test/queue/bounded_spsc.c'
source_filename = "/opt/libvsync/test/queue/bounded_spsc.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.bounded_spsc_t = type { ptr, %struct.vatomic32_s, %struct.vatomic32_s, i32 }
%struct.vatomic32_s = type { i32 }
%struct.point_s = type { i32, i32 }
%struct.run_info_t = type { i32, i32, i8, ptr }

@g_points = dso_local global [3 x ptr] zeroinitializer, align 4, !dbg !0
@g_queue = dso_local global %struct.bounded_spsc_t zeroinitializer, align 4, !dbg !92
@.str = private unnamed_addr constant [21 x i8] c"point->x == point->y\00", align 1, !dbg !53
@.str.1 = private unnamed_addr constant [40 x i8] c"/opt/libvsync/test/queue/bounded_spsc.c\00", align 1, !dbg !59
@__PRETTY_FUNCTION__.run = private unnamed_addr constant [18 x i8] c"void *run(void *)\00", align 1, !dbg !64
@.str.2 = private unnamed_addr constant [14 x i8] c"point->x == 1\00", align 1, !dbg !70
@.str.3 = private unnamed_addr constant [21 x i8] c"0 && \22dequeued NULL\22\00", align 1, !dbg !75
@g_buf = dso_local global [2 x ptr] zeroinitializer, align 4, !dbg !87
@.str.4 = private unnamed_addr constant [25 x i8] c"0 && \22allocation failed\22\00", align 1, !dbg !77
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !82
@g_cs_x = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !108
@.str.5 = private unnamed_addr constant [10 x i8] c"q == NULL\00", align 1, !dbg !110
@.str.6 = private unnamed_addr constant [17 x i8] c"q && \22q == NULL\22\00", align 1, !dbg !115
@.str.7 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_spsc.h\00", align 1, !dbg !120
@__PRETTY_FUNCTION__.bounded_spsc_enq = private unnamed_addr constant [57 x i8] c"bounded_ret_t bounded_spsc_enq(bounded_spsc_t *, void *)\00", align 1, !dbg !125
@.str.8 = private unnamed_addr constant [10 x i8] c"v == NULL\00", align 1, !dbg !130
@.str.9 = private unnamed_addr constant [17 x i8] c"v && \22v == NULL\22\00", align 1, !dbg !132
@__PRETTY_FUNCTION__.bounded_spsc_deq = private unnamed_addr constant [58 x i8] c"bounded_ret_t bounded_spsc_deq(bounded_spsc_t *, void **)\00", align 1, !dbg !134
@.str.10 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1, !dbg !139
@.str.11 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1, !dbg !142
@__PRETTY_FUNCTION__.bounded_spsc_init = private unnamed_addr constant [61 x i8] c"void bounded_spsc_init(bounded_spsc_t *, void **, vuint32_t)\00", align 1, !dbg !147
@.str.12 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1, !dbg !152
@.str.13 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1, !dbg !157

; Function Attrs: noinline nounwind optnone
define dso_local ptr @run(ptr noundef %0) #0 !dbg !173 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !175, !DIExpression(), !176)
    #dbg_declare(ptr %3, !177, !DIExpression(), !178)
  %11 = load ptr, ptr %2, align 4, !dbg !179
  %12 = ptrtoint ptr %11 to i32, !dbg !180
  store i32 %12, ptr %3, align 4, !dbg !178
  %13 = load i32, ptr %3, align 4, !dbg !181
  %14 = icmp eq i32 %13, 0, !dbg !183
  br i1 %14, label %15, label %40, !dbg !184

15:                                               ; preds = %1
    #dbg_declare(ptr %4, !185, !DIExpression(), !188)
  store i32 0, ptr %4, align 4, !dbg !188
  br label %16, !dbg !189

16:                                               ; preds = %36, %15
  %17 = load i32, ptr %4, align 4, !dbg !190
  %18 = icmp ult i32 %17, 3, !dbg !192
  br i1 %18, label %19, label %39, !dbg !193

19:                                               ; preds = %16
    #dbg_declare(ptr %5, !194, !DIExpression(), !196)
  %20 = load i32, ptr %4, align 4, !dbg !197
  %21 = getelementptr inbounds [3 x ptr], ptr @g_points, i32 0, i32 %20, !dbg !198
  %22 = load ptr, ptr %21, align 4, !dbg !198
  store ptr %22, ptr %5, align 4, !dbg !196
  %23 = load ptr, ptr %5, align 4, !dbg !199
  %24 = getelementptr inbounds %struct.point_s, ptr %23, i32 0, i32 0, !dbg !200
  store i32 1, ptr %24, align 4, !dbg !201
  %25 = load ptr, ptr %5, align 4, !dbg !202
  %26 = getelementptr inbounds %struct.point_s, ptr %25, i32 0, i32 1, !dbg !203
  store i32 1, ptr %26, align 4, !dbg !204
    #dbg_declare(ptr %6, !205, !DIExpression(), !208)
  store i32 0, ptr %6, align 4, !dbg !208
  br label %27, !dbg !208

27:                                               ; preds = %34, %19
  %28 = load ptr, ptr %5, align 4, !dbg !209
  %29 = call i32 @bounded_spsc_enq(ptr noundef @g_queue, ptr noundef %28), !dbg !209
  %30 = icmp ne i32 %29, 0, !dbg !209
  %31 = zext i1 %30 to i32, !dbg !209
  store i32 %31, ptr %6, align 4, !dbg !209
  %32 = load i32, ptr %6, align 4, !dbg !209
  %33 = icmp ne i32 %32, 0, !dbg !208
  br i1 %33, label %34, label %35, !dbg !208

34:                                               ; preds = %27
  br label %27, !dbg !209, !llvm.loop !211

35:                                               ; preds = %27
  br label %36, !dbg !214

36:                                               ; preds = %35
  %37 = load i32, ptr %4, align 4, !dbg !215
  %38 = add i32 %37, 1, !dbg !215
  store i32 %38, ptr %4, align 4, !dbg !215
  br label %16, !dbg !216, !llvm.loop !217

39:                                               ; preds = %16
  br label %81, !dbg !219

40:                                               ; preds = %1
    #dbg_declare(ptr %7, !220, !DIExpression(), !223)
  store i32 0, ptr %7, align 4, !dbg !223
  br label %41, !dbg !224

41:                                               ; preds = %77, %40
  %42 = load i32, ptr %7, align 4, !dbg !225
  %43 = icmp slt i32 %42, 3, !dbg !227
  br i1 %43, label %44, label %80, !dbg !228

44:                                               ; preds = %41
    #dbg_declare(ptr %8, !229, !DIExpression(), !231)
  store ptr null, ptr %8, align 4, !dbg !231
    #dbg_declare(ptr %9, !232, !DIExpression(), !234)
  store i32 0, ptr %9, align 4, !dbg !234
  br label %45, !dbg !234

45:                                               ; preds = %51, %44
  %46 = call i32 @bounded_spsc_deq(ptr noundef @g_queue, ptr noundef %8), !dbg !235
  %47 = icmp ne i32 %46, 0, !dbg !235
  %48 = zext i1 %47 to i32, !dbg !235
  store i32 %48, ptr %9, align 4, !dbg !235
  %49 = load i32, ptr %9, align 4, !dbg !235
  %50 = icmp ne i32 %49, 0, !dbg !234
  br i1 %50, label %51, label %52, !dbg !234

51:                                               ; preds = %45
  br label %45, !dbg !235, !llvm.loop !237

52:                                               ; preds = %45
    #dbg_declare(ptr %10, !239, !DIExpression(), !240)
  %53 = load ptr, ptr %8, align 4, !dbg !241
  store ptr %53, ptr %10, align 4, !dbg !240
  %54 = load ptr, ptr %10, align 4, !dbg !242
  %55 = icmp ne ptr %54, null, !dbg !242
  br i1 %55, label %56, label %75, !dbg !244

56:                                               ; preds = %52
  %57 = load ptr, ptr %10, align 4, !dbg !245
  %58 = getelementptr inbounds %struct.point_s, ptr %57, i32 0, i32 0, !dbg !245
  %59 = load i32, ptr %58, align 4, !dbg !245
  %60 = load ptr, ptr %10, align 4, !dbg !245
  %61 = getelementptr inbounds %struct.point_s, ptr %60, i32 0, i32 1, !dbg !245
  %62 = load i32, ptr %61, align 4, !dbg !245
  %63 = icmp eq i32 %59, %62, !dbg !245
  br i1 %63, label %64, label %65, !dbg !249

64:                                               ; preds = %56
  br label %66, !dbg !249

65:                                               ; preds = %56
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 49, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !245
  unreachable, !dbg !245

66:                                               ; preds = %64
  %67 = load ptr, ptr %10, align 4, !dbg !250
  %68 = getelementptr inbounds %struct.point_s, ptr %67, i32 0, i32 0, !dbg !250
  %69 = load i32, ptr %68, align 4, !dbg !250
  %70 = icmp eq i32 %69, 1, !dbg !250
  br i1 %70, label %71, label %72, !dbg !253

71:                                               ; preds = %66
  br label %73, !dbg !253

72:                                               ; preds = %66
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 50, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !250
  unreachable, !dbg !250

73:                                               ; preds = %71
  %74 = load ptr, ptr %10, align 4, !dbg !254
  call void @free(ptr noundef %74) #6, !dbg !255
  br label %76, !dbg !256

75:                                               ; preds = %52
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !257
  unreachable, !dbg !257

76:                                               ; preds = %73
  br label %77, !dbg !261

77:                                               ; preds = %76
  %78 = load i32, ptr %7, align 4, !dbg !262
  %79 = add nsw i32 %78, 1, !dbg !262
  store i32 %79, ptr %7, align 4, !dbg !262
  br label %41, !dbg !263, !llvm.loop !264

80:                                               ; preds = %41
  br label %81

81:                                               ; preds = %80, %39
  ret ptr null, !dbg !266
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_spsc_enq(ptr noundef %0, ptr noundef %1) #0 !dbg !267 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !272, !DIExpression(), !273)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !274, !DIExpression(), !275)
  %8 = load ptr, ptr %4, align 4, !dbg !276
  %9 = icmp ne ptr %8, null, !dbg !276
  br i1 %9, label %10, label %12, !dbg !276

10:                                               ; preds = %2
  br i1 true, label %11, label %12, !dbg !279

11:                                               ; preds = %10
  br label %13, !dbg !279

12:                                               ; preds = %10, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 66, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_enq) #5, !dbg !276
  unreachable, !dbg !276

13:                                               ; preds = %11
  %14 = load ptr, ptr %5, align 4, !dbg !280
  %15 = icmp ne ptr %14, null, !dbg !280
  br i1 %15, label %16, label %18, !dbg !280

16:                                               ; preds = %13
  br i1 true, label %17, label %18, !dbg !283

17:                                               ; preds = %16
  br label %19, !dbg !283

18:                                               ; preds = %16, %13
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.7, i32 noundef 67, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_enq) #5, !dbg !280
  unreachable, !dbg !280

19:                                               ; preds = %17
    #dbg_declare(ptr %6, !284, !DIExpression(), !285)
  %20 = load ptr, ptr %4, align 4, !dbg !286
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 2, !dbg !287
  %22 = call i32 @vatomic32_read_rlx(ptr noundef %21), !dbg !288
  store i32 %22, ptr %6, align 4, !dbg !285
    #dbg_declare(ptr %7, !289, !DIExpression(), !290)
  %23 = load ptr, ptr %4, align 4, !dbg !291
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 1, !dbg !292
  %25 = call i32 @vatomic32_read_rlx(ptr noundef %24), !dbg !293
  store i32 %25, ptr %7, align 4, !dbg !290
  %26 = load i32, ptr %6, align 4, !dbg !294
  %27 = load i32, ptr %7, align 4, !dbg !296
  %28 = sub i32 %26, %27, !dbg !297
  %29 = load ptr, ptr %4, align 4, !dbg !298
  %30 = getelementptr inbounds %struct.bounded_spsc_t, ptr %29, i32 0, i32 3, !dbg !299
  %31 = load i32, ptr %30, align 4, !dbg !299
  %32 = icmp eq i32 %28, %31, !dbg !300
  br i1 %32, label %33, label %34, !dbg !301

33:                                               ; preds = %19
  store i32 1, ptr %3, align 4, !dbg !302
  br label %49, !dbg !302

34:                                               ; preds = %19
  %35 = load ptr, ptr %5, align 4, !dbg !304
  %36 = load ptr, ptr %4, align 4, !dbg !305
  %37 = getelementptr inbounds %struct.bounded_spsc_t, ptr %36, i32 0, i32 0, !dbg !306
  %38 = load ptr, ptr %37, align 4, !dbg !306
  %39 = load i32, ptr %6, align 4, !dbg !307
  %40 = load ptr, ptr %4, align 4, !dbg !308
  %41 = getelementptr inbounds %struct.bounded_spsc_t, ptr %40, i32 0, i32 3, !dbg !309
  %42 = load i32, ptr %41, align 4, !dbg !309
  %43 = urem i32 %39, %42, !dbg !310
  %44 = getelementptr inbounds ptr, ptr %38, i32 %43, !dbg !305
  store ptr %35, ptr %44, align 4, !dbg !311
  %45 = load ptr, ptr %4, align 4, !dbg !312
  %46 = getelementptr inbounds %struct.bounded_spsc_t, ptr %45, i32 0, i32 2, !dbg !313
  %47 = load i32, ptr %6, align 4, !dbg !314
  %48 = add i32 %47, 1, !dbg !315
  call void @vatomic32_write_rel(ptr noundef %46, i32 noundef %48), !dbg !316
  store i32 0, ptr %3, align 4, !dbg !317
  br label %49, !dbg !317

49:                                               ; preds = %34, %33
  %50 = load i32, ptr %3, align 4, !dbg !318
  ret i32 %50, !dbg !318
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_spsc_deq(ptr noundef %0, ptr noundef %1) #0 !dbg !319 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !322, !DIExpression(), !323)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !324, !DIExpression(), !325)
  %8 = load ptr, ptr %4, align 4, !dbg !326
  %9 = icmp ne ptr %8, null, !dbg !326
  br i1 %9, label %10, label %12, !dbg !326

10:                                               ; preds = %2
  br i1 true, label %11, label %12, !dbg !329

11:                                               ; preds = %10
  br label %13, !dbg !329

12:                                               ; preds = %10, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 94, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_deq) #5, !dbg !326
  unreachable, !dbg !326

13:                                               ; preds = %11
  %14 = load ptr, ptr %5, align 4, !dbg !330
  %15 = icmp ne ptr %14, null, !dbg !330
  br i1 %15, label %16, label %18, !dbg !330

16:                                               ; preds = %13
  br i1 true, label %17, label %18, !dbg !333

17:                                               ; preds = %16
  br label %19, !dbg !333

18:                                               ; preds = %16, %13
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.7, i32 noundef 95, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_deq) #5, !dbg !330
  unreachable, !dbg !330

19:                                               ; preds = %17
    #dbg_declare(ptr %6, !334, !DIExpression(), !335)
  %20 = load ptr, ptr %4, align 4, !dbg !336
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 1, !dbg !337
  %22 = call i32 @vatomic32_read_rlx(ptr noundef %21), !dbg !338
  store i32 %22, ptr %6, align 4, !dbg !335
    #dbg_declare(ptr %7, !339, !DIExpression(), !340)
  %23 = load ptr, ptr %4, align 4, !dbg !341
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 2, !dbg !342
  %25 = call i32 @vatomic32_read_acq(ptr noundef %24), !dbg !343
  store i32 %25, ptr %7, align 4, !dbg !340
  %26 = load i32, ptr %7, align 4, !dbg !344
  %27 = load i32, ptr %6, align 4, !dbg !346
  %28 = sub i32 %26, %27, !dbg !347
  %29 = icmp eq i32 %28, 0, !dbg !348
  br i1 %29, label %30, label %31, !dbg !349

30:                                               ; preds = %19
  store i32 2, ptr %3, align 4, !dbg !350
  br label %47, !dbg !350

31:                                               ; preds = %19
  %32 = load ptr, ptr %4, align 4, !dbg !352
  %33 = getelementptr inbounds %struct.bounded_spsc_t, ptr %32, i32 0, i32 0, !dbg !353
  %34 = load ptr, ptr %33, align 4, !dbg !353
  %35 = load i32, ptr %6, align 4, !dbg !354
  %36 = load ptr, ptr %4, align 4, !dbg !355
  %37 = getelementptr inbounds %struct.bounded_spsc_t, ptr %36, i32 0, i32 3, !dbg !356
  %38 = load i32, ptr %37, align 4, !dbg !356
  %39 = urem i32 %35, %38, !dbg !357
  %40 = getelementptr inbounds ptr, ptr %34, i32 %39, !dbg !352
  %41 = load ptr, ptr %40, align 4, !dbg !352
  %42 = load ptr, ptr %5, align 4, !dbg !358
  store ptr %41, ptr %42, align 4, !dbg !359
  %43 = load ptr, ptr %4, align 4, !dbg !360
  %44 = getelementptr inbounds %struct.bounded_spsc_t, ptr %43, i32 0, i32 1, !dbg !361
  %45 = load i32, ptr %6, align 4, !dbg !362
  %46 = add i32 %45, 1, !dbg !363
  call void @vatomic32_write_rel(ptr noundef %44, i32 noundef %46), !dbg !364
  store i32 0, ptr %3, align 4, !dbg !365
  br label %47, !dbg !365

47:                                               ; preds = %31, %30
  %48 = load i32, ptr %3, align 4, !dbg !366
  ret i32 %48, !dbg !366
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !367 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @bounded_spsc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 2), !dbg !370
    #dbg_declare(ptr %2, !371, !DIExpression(), !373)
  store i32 0, ptr %2, align 4, !dbg !373
  br label %3, !dbg !374

3:                                                ; preds = %16, %0
  %4 = load i32, ptr %2, align 4, !dbg !375
  %5 = icmp ult i32 %4, 3, !dbg !377
  br i1 %5, label %6, label %19, !dbg !378

6:                                                ; preds = %3
  %7 = call noalias ptr @malloc(i32 noundef 8) #7, !dbg !379
  %8 = load i32, ptr %2, align 4, !dbg !381
  %9 = getelementptr inbounds [3 x ptr], ptr @g_points, i32 0, i32 %8, !dbg !382
  store ptr %7, ptr %9, align 4, !dbg !383
  %10 = load i32, ptr %2, align 4, !dbg !384
  %11 = getelementptr inbounds [3 x ptr], ptr @g_points, i32 0, i32 %10, !dbg !386
  %12 = load ptr, ptr %11, align 4, !dbg !386
  %13 = icmp eq ptr %12, null, !dbg !387
  br i1 %13, label %14, label %15, !dbg !388

14:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 67, ptr noundef @__PRETTY_FUNCTION__.main) #5, !dbg !389
  unreachable, !dbg !389

15:                                               ; preds = %6
  br label %16, !dbg !393

16:                                               ; preds = %15
  %17 = load i32, ptr %2, align 4, !dbg !394
  %18 = add i32 %17, 1, !dbg !394
  store i32 %18, ptr %2, align 4, !dbg !394
  br label %3, !dbg !395, !llvm.loop !396

19:                                               ; preds = %3
  call void @launch_threads(i32 noundef 2, ptr noundef @run), !dbg !398
  ret i32 0, !dbg !399
}

; Function Attrs: noinline nounwind optnone
define internal void @bounded_spsc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !400 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !403, !DIExpression(), !404)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !405, !DIExpression(), !406)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !407, !DIExpression(), !408)
  %7 = load ptr, ptr %5, align 4, !dbg !409
  %8 = icmp ne ptr %7, null, !dbg !409
  br i1 %8, label %9, label %11, !dbg !409

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !412

10:                                               ; preds = %9
  br label %12, !dbg !412

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.11, ptr noundef @.str.7, i32 noundef 45, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_init) #5, !dbg !409
  unreachable, !dbg !409

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4, !dbg !413
  %14 = icmp ne i32 %13, 0, !dbg !413
  br i1 %14, label %15, label %17, !dbg !413

15:                                               ; preds = %12
  br i1 true, label %16, label %17, !dbg !416

16:                                               ; preds = %15
  br label %18, !dbg !416

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.13, ptr noundef @.str.7, i32 noundef 46, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_init) #5, !dbg !413
  unreachable, !dbg !413

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 4, !dbg !417
  %20 = load ptr, ptr %4, align 4, !dbg !418
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 0, !dbg !419
  store ptr %19, ptr %21, align 4, !dbg !420
  %22 = load i32, ptr %6, align 4, !dbg !421
  %23 = load ptr, ptr %4, align 4, !dbg !422
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 3, !dbg !423
  store i32 %22, ptr %24, align 4, !dbg !424
  %25 = load ptr, ptr %4, align 4, !dbg !425
  %26 = getelementptr inbounds %struct.bounded_spsc_t, ptr %25, i32 0, i32 1, !dbg !426
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !427
  %27 = load ptr, ptr %4, align 4, !dbg !428
  %28 = getelementptr inbounds %struct.bounded_spsc_t, ptr %27, i32 0, i32 2, !dbg !429
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !430
  ret void, !dbg !431
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @launch_threads(i32 noundef %0, ptr noundef %1) #0 !dbg !432 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store i32 %0, ptr %3, align 4
    #dbg_declare(ptr %3, !435, !DIExpression(), !436)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !437, !DIExpression(), !438)
    #dbg_declare(ptr %5, !439, !DIExpression(), !440)
  %6 = load i32, ptr %3, align 4, !dbg !441
  %7 = mul i32 16, %6, !dbg !442
  %8 = call noalias ptr @malloc(i32 noundef %7) #7, !dbg !443
  store ptr %8, ptr %5, align 4, !dbg !440
  %9 = load ptr, ptr %5, align 4, !dbg !444
  %10 = load i32, ptr %3, align 4, !dbg !445
  %11 = load ptr, ptr %4, align 4, !dbg !446
  call void @create_threads(ptr noundef %9, i32 noundef %10, ptr noundef %11, i1 noundef zeroext true), !dbg !447
  %12 = load ptr, ptr %5, align 4, !dbg !448
  %13 = load i32, ptr %3, align 4, !dbg !449
  call void @await_threads(ptr noundef %12, i32 noundef %13), !dbg !450
  %14 = load ptr, ptr %5, align 4, !dbg !451
  call void @free(ptr noundef %14) #6, !dbg !452
  ret void, !dbg !453
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !454 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !460, !DIExpression(), !461)
  call void asm sideeffect "", "~{memory}"() #6, !dbg !462, !srcloc !463
    #dbg_declare(ptr %3, !464, !DIExpression(), !465)
  %5 = load ptr, ptr %2, align 4, !dbg !466
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !467
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !468
  store i32 %7, ptr %4, align 4, !dbg !468
  %8 = load i32, ptr %4, align 4, !dbg !468
  store i32 %8, ptr %3, align 4, !dbg !465
  call void asm sideeffect "", "~{memory}"() #6, !dbg !469, !srcloc !470
  %9 = load i32, ptr %3, align 4, !dbg !471
  ret i32 %9, !dbg !472
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !473 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !477, !DIExpression(), !478)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !479, !DIExpression(), !480)
  call void asm sideeffect "", "~{memory}"() #6, !dbg !481, !srcloc !482
  %6 = load ptr, ptr %3, align 4, !dbg !483
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !484
  %8 = load i32, ptr %4, align 4, !dbg !485
  store i32 %8, ptr %5, align 4, !dbg !486
  %9 = load i32, ptr %5, align 4, !dbg !486
  store atomic i32 %9, ptr %7 release, align 4, !dbg !486
  call void asm sideeffect "", "~{memory}"() #6, !dbg !487, !srcloc !488
  ret void, !dbg !489
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !490 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !491, !DIExpression(), !492)
  call void asm sideeffect "", "~{memory}"() #6, !dbg !493, !srcloc !494
    #dbg_declare(ptr %3, !495, !DIExpression(), !496)
  %5 = load ptr, ptr %2, align 4, !dbg !497
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !498
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !499
  store i32 %7, ptr %4, align 4, !dbg !499
  %8 = load i32, ptr %4, align 4, !dbg !499
  store i32 %8, ptr %3, align 4, !dbg !496
  call void asm sideeffect "", "~{memory}"() #6, !dbg !500, !srcloc !501
  %9 = load i32, ptr %3, align 4, !dbg !502
  ret i32 %9, !dbg !503
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !504 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !506, !DIExpression(), !507)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !508, !DIExpression(), !509)
  %5 = load ptr, ptr %3, align 4, !dbg !510
  %6 = load i32, ptr %4, align 4, !dbg !511
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !512
  ret void, !dbg !513
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !514 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !515, !DIExpression(), !516)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !517, !DIExpression(), !518)
  call void asm sideeffect "", "~{memory}"() #6, !dbg !519, !srcloc !520
  %6 = load ptr, ptr %3, align 4, !dbg !521
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !522
  %8 = load i32, ptr %4, align 4, !dbg !523
  store i32 %8, ptr %5, align 4, !dbg !524
  %9 = load i32, ptr %5, align 4, !dbg !524
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !524
  call void asm sideeffect "", "~{memory}"() #6, !dbg !525, !srcloc !526
  ret void, !dbg !527
}

; Function Attrs: noinline nounwind optnone
define internal void @create_threads(ptr noundef %0, i32 noundef %1, ptr noundef %2, i1 noundef zeroext %3) #0 !dbg !528 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i8, align 1
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !531, !DIExpression(), !532)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !533, !DIExpression(), !534)
  store ptr %2, ptr %7, align 4
    #dbg_declare(ptr %7, !535, !DIExpression(), !536)
  %10 = zext i1 %3 to i8
  store i8 %10, ptr %8, align 1
    #dbg_declare(ptr %8, !537, !DIExpression(), !538)
    #dbg_declare(ptr %9, !539, !DIExpression(), !540)
  store i32 0, ptr %9, align 4, !dbg !540
  store i32 0, ptr %9, align 4, !dbg !541
  br label %11, !dbg !543

11:                                               ; preds = %41, %4
  %12 = load i32, ptr %9, align 4, !dbg !544
  %13 = load i32, ptr %6, align 4, !dbg !546
  %14 = icmp ult i32 %12, %13, !dbg !547
  br i1 %14, label %15, label %44, !dbg !548

15:                                               ; preds = %11
  %16 = load i32, ptr %9, align 4, !dbg !549
  %17 = load ptr, ptr %5, align 4, !dbg !551
  %18 = load i32, ptr %9, align 4, !dbg !552
  %19 = getelementptr inbounds %struct.run_info_t, ptr %17, i32 %18, !dbg !551
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 1, !dbg !553
  store i32 %16, ptr %20, align 4, !dbg !554
  %21 = load ptr, ptr %7, align 4, !dbg !555
  %22 = load ptr, ptr %5, align 4, !dbg !556
  %23 = load i32, ptr %9, align 4, !dbg !557
  %24 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 %23, !dbg !556
  %25 = getelementptr inbounds %struct.run_info_t, ptr %24, i32 0, i32 3, !dbg !558
  store ptr %21, ptr %25, align 4, !dbg !559
  %26 = load i8, ptr %8, align 1, !dbg !560
  %27 = trunc i8 %26 to i1, !dbg !560
  %28 = load ptr, ptr %5, align 4, !dbg !561
  %29 = load i32, ptr %9, align 4, !dbg !562
  %30 = getelementptr inbounds %struct.run_info_t, ptr %28, i32 %29, !dbg !561
  %31 = getelementptr inbounds %struct.run_info_t, ptr %30, i32 0, i32 2, !dbg !563
  %32 = zext i1 %27 to i8, !dbg !564
  store i8 %32, ptr %31, align 4, !dbg !564
  %33 = load ptr, ptr %5, align 4, !dbg !565
  %34 = load i32, ptr %9, align 4, !dbg !566
  %35 = getelementptr inbounds %struct.run_info_t, ptr %33, i32 %34, !dbg !565
  %36 = getelementptr inbounds %struct.run_info_t, ptr %35, i32 0, i32 0, !dbg !567
  %37 = load ptr, ptr %5, align 4, !dbg !568
  %38 = load i32, ptr %9, align 4, !dbg !569
  %39 = getelementptr inbounds %struct.run_info_t, ptr %37, i32 %38, !dbg !568
  %40 = call i32 @pthread_create(ptr noundef %36, ptr noundef null, ptr noundef @common_run, ptr noundef %39) #6, !dbg !570
  br label %41, !dbg !571

41:                                               ; preds = %15
  %42 = load i32, ptr %9, align 4, !dbg !572
  %43 = add i32 %42, 1, !dbg !572
  store i32 %43, ptr %9, align 4, !dbg !572
  br label %11, !dbg !573, !llvm.loop !574

44:                                               ; preds = %11
  ret void, !dbg !576
}

; Function Attrs: noinline nounwind optnone
define internal void @await_threads(ptr noundef %0, i32 noundef %1) #0 !dbg !577 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !580, !DIExpression(), !581)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !582, !DIExpression(), !583)
    #dbg_declare(ptr %5, !584, !DIExpression(), !585)
  store i32 0, ptr %5, align 4, !dbg !585
  store i32 0, ptr %5, align 4, !dbg !586
  br label %6, !dbg !588

6:                                                ; preds = %17, %2
  %7 = load i32, ptr %5, align 4, !dbg !589
  %8 = load i32, ptr %4, align 4, !dbg !591
  %9 = icmp ult i32 %7, %8, !dbg !592
  br i1 %9, label %10, label %20, !dbg !593

10:                                               ; preds = %6
  %11 = load ptr, ptr %3, align 4, !dbg !594
  %12 = load i32, ptr %5, align 4, !dbg !596
  %13 = getelementptr inbounds %struct.run_info_t, ptr %11, i32 %12, !dbg !594
  %14 = getelementptr inbounds %struct.run_info_t, ptr %13, i32 0, i32 0, !dbg !597
  %15 = load i32, ptr %14, align 4, !dbg !597
  %16 = call i32 @pthread_join(i32 noundef %15, ptr noundef null), !dbg !598
  br label %17, !dbg !599

17:                                               ; preds = %10
  %18 = load i32, ptr %5, align 4, !dbg !600
  %19 = add i32 %18, 1, !dbg !600
  store i32 %19, ptr %5, align 4, !dbg !600
  br label %6, !dbg !601, !llvm.loop !602

20:                                               ; preds = %6
  ret void, !dbg !604
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @common_run(ptr noundef %0) #0 !dbg !605 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !606, !DIExpression(), !607)
    #dbg_declare(ptr %3, !608, !DIExpression(), !609)
  %4 = load ptr, ptr %2, align 4, !dbg !610
  store ptr %4, ptr %3, align 4, !dbg !609
  %5 = load ptr, ptr %3, align 4, !dbg !611
  %6 = getelementptr inbounds %struct.run_info_t, ptr %5, i32 0, i32 2, !dbg !613
  %7 = load i8, ptr %6, align 4, !dbg !613
  %8 = trunc i8 %7 to i1, !dbg !613
  br i1 %8, label %9, label %13, !dbg !614

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 4, !dbg !615
  %11 = getelementptr inbounds %struct.run_info_t, ptr %10, i32 0, i32 1, !dbg !616
  %12 = load i32, ptr %11, align 4, !dbg !616
  call void @set_cpu_affinity(i32 noundef %12), !dbg !617
  br label %13, !dbg !617

13:                                               ; preds = %9, %1
  %14 = load ptr, ptr %3, align 4, !dbg !618
  %15 = getelementptr inbounds %struct.run_info_t, ptr %14, i32 0, i32 3, !dbg !619
  %16 = load ptr, ptr %15, align 4, !dbg !619
  %17 = load ptr, ptr %3, align 4, !dbg !620
  %18 = getelementptr inbounds %struct.run_info_t, ptr %17, i32 0, i32 1, !dbg !621
  %19 = load i32, ptr %18, align 4, !dbg !621
  %20 = inttoptr i32 %19 to ptr, !dbg !622
  %21 = call ptr %16(ptr noundef %20), !dbg !618
  ret ptr %21, !dbg !623
}

; Function Attrs: noinline nounwind optnone
define internal void @set_cpu_affinity(i32 noundef %0) #0 !dbg !624 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !627, !DIExpression(), !628)
  br label %3, !dbg !629

3:                                                ; preds = %1
  br label %4, !dbg !630

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !632
  br label %6, !dbg !632

6:                                                ; preds = %4
  br label %7, !dbg !634

7:                                                ; preds = %6
  br label %8, !dbg !632

8:                                                ; preds = %7
  br label %9, !dbg !630

9:                                                ; preds = %8
  ret void, !dbg !636
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #4

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #5 = { cold noreturn nounwind }
attributes #6 = { nounwind }
attributes #7 = { nounwind allocsize(0) }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!165, !166, !167, !168, !169, !170, !171}
!llvm.ident = !{!172}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_points", scope: !2, file: !24, line: 27, type: !162, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !52, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/queue/bounded_spsc.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "831d4cb2cebb032ec9c6165e5dff19fb")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 9, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "libvsync/include/vsync/queue/internal/bounded_ret.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7f91f7bb79cf6944507caf74a704b2fe")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "QUEUE_BOUNDED_OK", value: 0)
!10 = !DIEnumerator(name: "QUEUE_BOUNDED_FULL", value: 1)
!11 = !DIEnumerator(name: "QUEUE_BOUNDED_EMPTY", value: 2)
!12 = !DIEnumerator(name: "QUEUE_BOUNDED_AGAIN", value: 3)
!13 = !{!14, !18, !21, !22, !28, !34}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 51, baseType: !16)
!15 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !17, line: 18, baseType: !7)
!17 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 45, baseType: !19)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !20, line: 85, baseType: !7)
!20 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "point_t", file: !24, line: 21, baseType: !25)
!24 = !DIFile(filename: "libvsync/test/queue/bounded_spsc.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "831d4cb2cebb032ec9c6165e5dff19fb")
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "point_s", file: !24, line: 18, size: 64, elements: !26)
!26 = !{!27, !33}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !25, file: !24, line: 19, baseType: !28, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 43, baseType: !29)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !30, line: 26, baseType: !31)
!30 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !32, line: 42, baseType: !7)
!32 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!33 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !25, file: !24, line: 20, baseType: !28, size: 32, offset: 32)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "run_info_t", file: !36, line: 46, baseType: !37)
!36 = !DIFile(filename: "libvsync/test/include/test/thread_launcher.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6c0e764b4717a6c250de9f7099604c45")
!37 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !36, line: 41, size: 128, elements: !38)
!38 = !{!39, !43, !44, !47}
!39 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !37, file: !36, line: 42, baseType: !40, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !41, line: 27, baseType: !42)
!41 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!42 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !37, file: !36, line: 43, baseType: !14, size: 32, offset: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "assign_me_to_core", scope: !37, file: !36, line: 44, baseType: !45, size: 8, offset: 64)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !15, line: 52, baseType: !46)
!46 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "run_fun", scope: !37, file: !36, line: 45, baseType: !48, size: 32, offset: 96)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "thread_fun_t", file: !36, line: 39, baseType: !49)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 32)
!50 = !DISubroutineType(types: !51)
!51 = !{!21, !21}
!52 = !{!53, !59, !64, !70, !75, !77, !82, !87, !92, !108, !0, !110, !115, !120, !125, !130, !132, !134, !139, !142, !147, !152, !157}
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !24, line: 49, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 168, elements: !57)
!56 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!57 = !{!58}
!58 = !DISubrange(count: 21)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !24, line: 49, type: !61, isLocal: true, isDefinition: true)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 320, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 40)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(scope: null, file: !24, line: 49, type: !66, isLocal: true, isDefinition: true)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 144, elements: !68)
!67 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !56)
!68 = !{!69}
!69 = !DISubrange(count: 18)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !24, line: 50, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 112, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 14)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !24, line: 53, type: !55, isLocal: true, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !24, line: 67, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 200, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 25)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !24, line: 67, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 120, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 15)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(name: "g_buf", scope: !2, file: !24, line: 23, type: !89, isLocal: false, isDefinition: true)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 64, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 2)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !24, line: 24, type: !94, isLocal: false, isDefinition: true)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_spsc_t", file: !95, line: 33, baseType: !96)
!95 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_spsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ce625971481aa0d986d34d2410499161")
!96 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !95, line: 28, size: 128, elements: !97)
!97 = !{!98, !100, !106, !107}
!98 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !96, file: !95, line: 29, baseType: !99, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !96, file: !95, line: 30, baseType: !101, size: 32, align: 32, offset: 32)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !102, line: 35, baseType: !103)
!102 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !102, line: 33, size: 32, align: 32, elements: !104)
!104 = !{!105}
!105 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !103, file: !102, line: 34, baseType: !28, size: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !96, file: !95, line: 31, baseType: !101, size: 32, align: 32, offset: 64)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !96, file: !95, line: 32, baseType: !28, size: 32, offset: 96)
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !24, line: 25, type: !101, isLocal: false, isDefinition: true)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !95, line: 66, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 80, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 10)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !95, line: 66, type: !117, isLocal: true, isDefinition: true)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 136, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 17)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !95, line: 66, type: !122, isLocal: true, isDefinition: true)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 392, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 49)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(scope: null, file: !95, line: 66, type: !127, isLocal: true, isDefinition: true)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 456, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 57)
!130 = !DIGlobalVariableExpression(var: !131, expr: !DIExpression())
!131 = distinct !DIGlobalVariable(scope: null, file: !95, line: 67, type: !112, isLocal: true, isDefinition: true)
!132 = !DIGlobalVariableExpression(var: !133, expr: !DIExpression())
!133 = distinct !DIGlobalVariable(scope: null, file: !95, line: 67, type: !117, isLocal: true, isDefinition: true)
!134 = !DIGlobalVariableExpression(var: !135, expr: !DIExpression())
!135 = distinct !DIGlobalVariable(scope: null, file: !95, line: 94, type: !136, isLocal: true, isDefinition: true)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 464, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 58)
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(scope: null, file: !95, line: 45, type: !141, isLocal: true, isDefinition: true)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 120, elements: !85)
!142 = !DIGlobalVariableExpression(var: !143, expr: !DIExpression())
!143 = distinct !DIGlobalVariable(scope: null, file: !95, line: 45, type: !144, isLocal: true, isDefinition: true)
!144 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 176, elements: !145)
!145 = !{!146}
!146 = !DISubrange(count: 22)
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(scope: null, file: !95, line: 45, type: !149, isLocal: true, isDefinition: true)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 488, elements: !150)
!150 = !{!151}
!151 = !DISubrange(count: 61)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(scope: null, file: !95, line: 46, type: !154, isLocal: true, isDefinition: true)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 152, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 19)
!157 = !DIGlobalVariableExpression(var: !158, expr: !DIExpression())
!158 = distinct !DIGlobalVariable(scope: null, file: !95, line: 46, type: !159, isLocal: true, isDefinition: true)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 248, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 31)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 3)
!165 = !{i32 7, !"Dwarf Version", i32 5}
!166 = !{i32 2, !"Debug Info Version", i32 3}
!167 = !{i32 1, !"wchar_size", i32 4}
!168 = !{i32 1, !"min_enum_size", i32 4}
!169 = !{i32 8, !"PIC Level", i32 2}
!170 = !{i32 7, !"PIE Level", i32 2}
!171 = !{i32 7, !"frame-pointer", i32 2}
!172 = !{!"Debian clang version 19.1.7 (3+b1)"}
!173 = distinct !DISubprogram(name: "run", scope: !24, file: !24, line: 30, type: !50, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !174)
!174 = !{}
!175 = !DILocalVariable(name: "arg", arg: 1, scope: !173, file: !24, line: 30, type: !21)
!176 = !DILocation(line: 30, column: 11, scope: !173)
!177 = !DILocalVariable(name: "tid", scope: !173, file: !24, line: 32, type: !14)
!178 = !DILocation(line: 32, column: 13, scope: !173)
!179 = !DILocation(line: 32, column: 40, scope: !173)
!180 = !DILocation(line: 32, column: 28, scope: !173)
!181 = !DILocation(line: 34, column: 9, scope: !182)
!182 = distinct !DILexicalBlock(scope: !173, file: !24, line: 34, column: 9)
!183 = !DILocation(line: 34, column: 13, scope: !182)
!184 = !DILocation(line: 34, column: 9, scope: !173)
!185 = !DILocalVariable(name: "i", scope: !186, file: !24, line: 35, type: !14)
!186 = distinct !DILexicalBlock(scope: !187, file: !24, line: 35, column: 9)
!187 = distinct !DILexicalBlock(scope: !182, file: !24, line: 34, column: 19)
!188 = !DILocation(line: 35, column: 22, scope: !186)
!189 = !DILocation(line: 35, column: 14, scope: !186)
!190 = !DILocation(line: 35, column: 29, scope: !191)
!191 = distinct !DILexicalBlock(scope: !186, file: !24, line: 35, column: 9)
!192 = !DILocation(line: 35, column: 31, scope: !191)
!193 = !DILocation(line: 35, column: 9, scope: !186)
!194 = !DILocalVariable(name: "point", scope: !195, file: !24, line: 36, type: !22)
!195 = distinct !DILexicalBlock(scope: !191, file: !24, line: 35, column: 46)
!196 = !DILocation(line: 36, column: 22, scope: !195)
!197 = !DILocation(line: 36, column: 39, scope: !195)
!198 = !DILocation(line: 36, column: 30, scope: !195)
!199 = !DILocation(line: 37, column: 13, scope: !195)
!200 = !DILocation(line: 37, column: 20, scope: !195)
!201 = !DILocation(line: 37, column: 28, scope: !195)
!202 = !DILocation(line: 38, column: 13, scope: !195)
!203 = !DILocation(line: 38, column: 20, scope: !195)
!204 = !DILocation(line: 38, column: 28, scope: !195)
!205 = !DILocalVariable(name: "tmp", scope: !206, file: !24, line: 39, type: !207)
!206 = distinct !DILexicalBlock(scope: !195, file: !24, line: 39, column: 13)
!207 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!208 = !DILocation(line: 39, column: 13, scope: !206)
!209 = !DILocation(line: 39, column: 13, scope: !210)
!210 = distinct !DILexicalBlock(scope: !206, file: !24, line: 39, column: 13)
!211 = distinct !{!211, !208, !212, !213}
!212 = !DILocation(line: 40, column: 17, scope: !206)
!213 = !{!"llvm.loop.mustprogress"}
!214 = !DILocation(line: 41, column: 9, scope: !195)
!215 = !DILocation(line: 35, column: 42, scope: !191)
!216 = !DILocation(line: 35, column: 9, scope: !191)
!217 = distinct !{!217, !193, !218, !213}
!218 = !DILocation(line: 41, column: 9, scope: !186)
!219 = !DILocation(line: 42, column: 5, scope: !187)
!220 = !DILocalVariable(name: "i", scope: !221, file: !24, line: 43, type: !207)
!221 = distinct !DILexicalBlock(scope: !222, file: !24, line: 43, column: 9)
!222 = distinct !DILexicalBlock(scope: !182, file: !24, line: 42, column: 12)
!223 = !DILocation(line: 43, column: 18, scope: !221)
!224 = !DILocation(line: 43, column: 14, scope: !221)
!225 = !DILocation(line: 43, column: 25, scope: !226)
!226 = distinct !DILexicalBlock(scope: !221, file: !24, line: 43, column: 9)
!227 = !DILocation(line: 43, column: 27, scope: !226)
!228 = !DILocation(line: 43, column: 9, scope: !221)
!229 = !DILocalVariable(name: "r", scope: !230, file: !24, line: 44, type: !21)
!230 = distinct !DILexicalBlock(scope: !226, file: !24, line: 43, column: 42)
!231 = !DILocation(line: 44, column: 19, scope: !230)
!232 = !DILocalVariable(name: "tmp", scope: !233, file: !24, line: 45, type: !207)
!233 = distinct !DILexicalBlock(scope: !230, file: !24, line: 45, column: 13)
!234 = !DILocation(line: 45, column: 13, scope: !233)
!235 = !DILocation(line: 45, column: 13, scope: !236)
!236 = distinct !DILexicalBlock(scope: !233, file: !24, line: 45, column: 13)
!237 = distinct !{!237, !234, !238, !213}
!238 = !DILocation(line: 46, column: 17, scope: !233)
!239 = !DILocalVariable(name: "point", scope: !230, file: !24, line: 47, type: !22)
!240 = !DILocation(line: 47, column: 22, scope: !230)
!241 = !DILocation(line: 47, column: 41, scope: !230)
!242 = !DILocation(line: 48, column: 17, scope: !243)
!243 = distinct !DILexicalBlock(scope: !230, file: !24, line: 48, column: 17)
!244 = !DILocation(line: 48, column: 17, scope: !230)
!245 = !DILocation(line: 49, column: 17, scope: !246)
!246 = distinct !DILexicalBlock(scope: !247, file: !24, line: 49, column: 17)
!247 = distinct !DILexicalBlock(scope: !248, file: !24, line: 49, column: 17)
!248 = distinct !DILexicalBlock(scope: !243, file: !24, line: 48, column: 24)
!249 = !DILocation(line: 49, column: 17, scope: !247)
!250 = !DILocation(line: 50, column: 17, scope: !251)
!251 = distinct !DILexicalBlock(scope: !252, file: !24, line: 50, column: 17)
!252 = distinct !DILexicalBlock(scope: !248, file: !24, line: 50, column: 17)
!253 = !DILocation(line: 50, column: 17, scope: !252)
!254 = !DILocation(line: 51, column: 22, scope: !248)
!255 = !DILocation(line: 51, column: 17, scope: !248)
!256 = !DILocation(line: 52, column: 13, scope: !248)
!257 = !DILocation(line: 53, column: 17, scope: !258)
!258 = distinct !DILexicalBlock(scope: !259, file: !24, line: 53, column: 17)
!259 = distinct !DILexicalBlock(scope: !260, file: !24, line: 53, column: 17)
!260 = distinct !DILexicalBlock(scope: !243, file: !24, line: 52, column: 20)
!261 = !DILocation(line: 55, column: 9, scope: !230)
!262 = !DILocation(line: 43, column: 38, scope: !226)
!263 = !DILocation(line: 43, column: 9, scope: !226)
!264 = distinct !{!264, !228, !265, !213}
!265 = !DILocation(line: 55, column: 9, scope: !221)
!266 = !DILocation(line: 57, column: 5, scope: !173)
!267 = distinct !DISubprogram(name: "bounded_spsc_enq", scope: !95, file: !95, line: 64, type: !268, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!268 = !DISubroutineType(types: !269)
!269 = !{!270, !271, !21}
!270 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_ret_t", file: !6, line: 14, baseType: !5)
!271 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 32)
!272 = !DILocalVariable(name: "q", arg: 1, scope: !267, file: !95, line: 64, type: !271)
!273 = !DILocation(line: 64, column: 34, scope: !267)
!274 = !DILocalVariable(name: "v", arg: 2, scope: !267, file: !95, line: 64, type: !21)
!275 = !DILocation(line: 64, column: 43, scope: !267)
!276 = !DILocation(line: 66, column: 5, scope: !277)
!277 = distinct !DILexicalBlock(scope: !278, file: !95, line: 66, column: 5)
!278 = distinct !DILexicalBlock(scope: !267, file: !95, line: 66, column: 5)
!279 = !DILocation(line: 66, column: 5, scope: !278)
!280 = !DILocation(line: 67, column: 5, scope: !281)
!281 = distinct !DILexicalBlock(scope: !282, file: !95, line: 67, column: 5)
!282 = distinct !DILexicalBlock(scope: !267, file: !95, line: 67, column: 5)
!283 = !DILocation(line: 67, column: 5, scope: !282)
!284 = !DILocalVariable(name: "tail", scope: !267, file: !95, line: 69, type: !28)
!285 = !DILocation(line: 69, column: 15, scope: !267)
!286 = !DILocation(line: 69, column: 42, scope: !267)
!287 = !DILocation(line: 69, column: 45, scope: !267)
!288 = !DILocation(line: 69, column: 22, scope: !267)
!289 = !DILocalVariable(name: "head", scope: !267, file: !95, line: 70, type: !28)
!290 = !DILocation(line: 70, column: 15, scope: !267)
!291 = !DILocation(line: 70, column: 42, scope: !267)
!292 = !DILocation(line: 70, column: 45, scope: !267)
!293 = !DILocation(line: 70, column: 22, scope: !267)
!294 = !DILocation(line: 72, column: 9, scope: !295)
!295 = distinct !DILexicalBlock(scope: !267, file: !95, line: 72, column: 9)
!296 = !DILocation(line: 72, column: 16, scope: !295)
!297 = !DILocation(line: 72, column: 14, scope: !295)
!298 = !DILocation(line: 72, column: 24, scope: !295)
!299 = !DILocation(line: 72, column: 27, scope: !295)
!300 = !DILocation(line: 72, column: 21, scope: !295)
!301 = !DILocation(line: 72, column: 9, scope: !267)
!302 = !DILocation(line: 73, column: 9, scope: !303)
!303 = distinct !DILexicalBlock(scope: !295, file: !95, line: 72, column: 33)
!304 = !DILocation(line: 76, column: 30, scope: !267)
!305 = !DILocation(line: 76, column: 5, scope: !267)
!306 = !DILocation(line: 76, column: 8, scope: !267)
!307 = !DILocation(line: 76, column: 12, scope: !267)
!308 = !DILocation(line: 76, column: 19, scope: !267)
!309 = !DILocation(line: 76, column: 22, scope: !267)
!310 = !DILocation(line: 76, column: 17, scope: !267)
!311 = !DILocation(line: 76, column: 28, scope: !267)
!312 = !DILocation(line: 77, column: 26, scope: !267)
!313 = !DILocation(line: 77, column: 29, scope: !267)
!314 = !DILocation(line: 77, column: 35, scope: !267)
!315 = !DILocation(line: 77, column: 40, scope: !267)
!316 = !DILocation(line: 77, column: 5, scope: !267)
!317 = !DILocation(line: 79, column: 5, scope: !267)
!318 = !DILocation(line: 80, column: 1, scope: !267)
!319 = distinct !DISubprogram(name: "bounded_spsc_deq", scope: !95, file: !95, line: 92, type: !320, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!320 = !DISubroutineType(types: !321)
!321 = !{!270, !271, !99}
!322 = !DILocalVariable(name: "q", arg: 1, scope: !319, file: !95, line: 92, type: !271)
!323 = !DILocation(line: 92, column: 34, scope: !319)
!324 = !DILocalVariable(name: "v", arg: 2, scope: !319, file: !95, line: 92, type: !99)
!325 = !DILocation(line: 92, column: 44, scope: !319)
!326 = !DILocation(line: 94, column: 5, scope: !327)
!327 = distinct !DILexicalBlock(scope: !328, file: !95, line: 94, column: 5)
!328 = distinct !DILexicalBlock(scope: !319, file: !95, line: 94, column: 5)
!329 = !DILocation(line: 94, column: 5, scope: !328)
!330 = !DILocation(line: 95, column: 5, scope: !331)
!331 = distinct !DILexicalBlock(scope: !332, file: !95, line: 95, column: 5)
!332 = distinct !DILexicalBlock(scope: !319, file: !95, line: 95, column: 5)
!333 = !DILocation(line: 95, column: 5, scope: !332)
!334 = !DILocalVariable(name: "head", scope: !319, file: !95, line: 97, type: !28)
!335 = !DILocation(line: 97, column: 15, scope: !319)
!336 = !DILocation(line: 97, column: 42, scope: !319)
!337 = !DILocation(line: 97, column: 45, scope: !319)
!338 = !DILocation(line: 97, column: 22, scope: !319)
!339 = !DILocalVariable(name: "tail", scope: !319, file: !95, line: 98, type: !28)
!340 = !DILocation(line: 98, column: 15, scope: !319)
!341 = !DILocation(line: 98, column: 42, scope: !319)
!342 = !DILocation(line: 98, column: 45, scope: !319)
!343 = !DILocation(line: 98, column: 22, scope: !319)
!344 = !DILocation(line: 100, column: 9, scope: !345)
!345 = distinct !DILexicalBlock(scope: !319, file: !95, line: 100, column: 9)
!346 = !DILocation(line: 100, column: 16, scope: !345)
!347 = !DILocation(line: 100, column: 14, scope: !345)
!348 = !DILocation(line: 100, column: 21, scope: !345)
!349 = !DILocation(line: 100, column: 9, scope: !319)
!350 = !DILocation(line: 101, column: 9, scope: !351)
!351 = distinct !DILexicalBlock(scope: !345, file: !95, line: 100, column: 27)
!352 = !DILocation(line: 104, column: 10, scope: !319)
!353 = !DILocation(line: 104, column: 13, scope: !319)
!354 = !DILocation(line: 104, column: 17, scope: !319)
!355 = !DILocation(line: 104, column: 24, scope: !319)
!356 = !DILocation(line: 104, column: 27, scope: !319)
!357 = !DILocation(line: 104, column: 22, scope: !319)
!358 = !DILocation(line: 104, column: 6, scope: !319)
!359 = !DILocation(line: 104, column: 8, scope: !319)
!360 = !DILocation(line: 105, column: 26, scope: !319)
!361 = !DILocation(line: 105, column: 29, scope: !319)
!362 = !DILocation(line: 105, column: 35, scope: !319)
!363 = !DILocation(line: 105, column: 40, scope: !319)
!364 = !DILocation(line: 105, column: 5, scope: !319)
!365 = !DILocation(line: 107, column: 5, scope: !319)
!366 = !DILocation(line: 108, column: 1, scope: !319)
!367 = distinct !DISubprogram(name: "main", scope: !24, file: !24, line: 61, type: !368, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !174)
!368 = !DISubroutineType(types: !369)
!369 = !{!207}
!370 = !DILocation(line: 63, column: 5, scope: !367)
!371 = !DILocalVariable(name: "i", scope: !372, file: !24, line: 64, type: !14)
!372 = distinct !DILexicalBlock(scope: !367, file: !24, line: 64, column: 5)
!373 = !DILocation(line: 64, column: 18, scope: !372)
!374 = !DILocation(line: 64, column: 10, scope: !372)
!375 = !DILocation(line: 64, column: 25, scope: !376)
!376 = distinct !DILexicalBlock(scope: !372, file: !24, line: 64, column: 5)
!377 = !DILocation(line: 64, column: 27, scope: !376)
!378 = !DILocation(line: 64, column: 5, scope: !372)
!379 = !DILocation(line: 65, column: 23, scope: !380)
!380 = distinct !DILexicalBlock(scope: !376, file: !24, line: 64, column: 42)
!381 = !DILocation(line: 65, column: 18, scope: !380)
!382 = !DILocation(line: 65, column: 9, scope: !380)
!383 = !DILocation(line: 65, column: 21, scope: !380)
!384 = !DILocation(line: 66, column: 22, scope: !385)
!385 = distinct !DILexicalBlock(scope: !380, file: !24, line: 66, column: 13)
!386 = !DILocation(line: 66, column: 13, scope: !385)
!387 = !DILocation(line: 66, column: 25, scope: !385)
!388 = !DILocation(line: 66, column: 13, scope: !380)
!389 = !DILocation(line: 67, column: 13, scope: !390)
!390 = distinct !DILexicalBlock(scope: !391, file: !24, line: 67, column: 13)
!391 = distinct !DILexicalBlock(scope: !392, file: !24, line: 67, column: 13)
!392 = distinct !DILexicalBlock(scope: !385, file: !24, line: 66, column: 34)
!393 = !DILocation(line: 69, column: 5, scope: !380)
!394 = !DILocation(line: 64, column: 38, scope: !376)
!395 = !DILocation(line: 64, column: 5, scope: !376)
!396 = distinct !{!396, !378, !397, !213}
!397 = !DILocation(line: 69, column: 5, scope: !372)
!398 = !DILocation(line: 70, column: 5, scope: !367)
!399 = !DILocation(line: 71, column: 5, scope: !367)
!400 = distinct !DISubprogram(name: "bounded_spsc_init", scope: !95, file: !95, line: 43, type: !401, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!401 = !DISubroutineType(types: !402)
!402 = !{null, !271, !99, !28}
!403 = !DILocalVariable(name: "q", arg: 1, scope: !400, file: !95, line: 43, type: !271)
!404 = !DILocation(line: 43, column: 35, scope: !400)
!405 = !DILocalVariable(name: "b", arg: 2, scope: !400, file: !95, line: 43, type: !99)
!406 = !DILocation(line: 43, column: 45, scope: !400)
!407 = !DILocalVariable(name: "s", arg: 3, scope: !400, file: !95, line: 43, type: !28)
!408 = !DILocation(line: 43, column: 58, scope: !400)
!409 = !DILocation(line: 45, column: 5, scope: !410)
!410 = distinct !DILexicalBlock(scope: !411, file: !95, line: 45, column: 5)
!411 = distinct !DILexicalBlock(scope: !400, file: !95, line: 45, column: 5)
!412 = !DILocation(line: 45, column: 5, scope: !411)
!413 = !DILocation(line: 46, column: 5, scope: !414)
!414 = distinct !DILexicalBlock(scope: !415, file: !95, line: 46, column: 5)
!415 = distinct !DILexicalBlock(scope: !400, file: !95, line: 46, column: 5)
!416 = !DILocation(line: 46, column: 5, scope: !415)
!417 = !DILocation(line: 48, column: 15, scope: !400)
!418 = !DILocation(line: 48, column: 5, scope: !400)
!419 = !DILocation(line: 48, column: 8, scope: !400)
!420 = !DILocation(line: 48, column: 13, scope: !400)
!421 = !DILocation(line: 49, column: 15, scope: !400)
!422 = !DILocation(line: 49, column: 5, scope: !400)
!423 = !DILocation(line: 49, column: 8, scope: !400)
!424 = !DILocation(line: 49, column: 13, scope: !400)
!425 = !DILocation(line: 51, column: 21, scope: !400)
!426 = !DILocation(line: 51, column: 24, scope: !400)
!427 = !DILocation(line: 51, column: 5, scope: !400)
!428 = !DILocation(line: 52, column: 21, scope: !400)
!429 = !DILocation(line: 52, column: 24, scope: !400)
!430 = !DILocation(line: 52, column: 5, scope: !400)
!431 = !DILocation(line: 53, column: 1, scope: !400)
!432 = distinct !DISubprogram(name: "launch_threads", scope: !36, file: !36, line: 119, type: !433, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!433 = !DISubroutineType(types: !434)
!434 = !{null, !14, !48}
!435 = !DILocalVariable(name: "thread_count", arg: 1, scope: !432, file: !36, line: 119, type: !14)
!436 = !DILocation(line: 119, column: 24, scope: !432)
!437 = !DILocalVariable(name: "fun", arg: 2, scope: !432, file: !36, line: 119, type: !48)
!438 = !DILocation(line: 119, column: 51, scope: !432)
!439 = !DILocalVariable(name: "threads", scope: !432, file: !36, line: 121, type: !34)
!440 = !DILocation(line: 121, column: 17, scope: !432)
!441 = !DILocation(line: 121, column: 55, scope: !432)
!442 = !DILocation(line: 121, column: 53, scope: !432)
!443 = !DILocation(line: 121, column: 27, scope: !432)
!444 = !DILocation(line: 123, column: 20, scope: !432)
!445 = !DILocation(line: 123, column: 29, scope: !432)
!446 = !DILocation(line: 123, column: 43, scope: !432)
!447 = !DILocation(line: 123, column: 5, scope: !432)
!448 = !DILocation(line: 125, column: 19, scope: !432)
!449 = !DILocation(line: 125, column: 28, scope: !432)
!450 = !DILocation(line: 125, column: 5, scope: !432)
!451 = !DILocation(line: 127, column: 10, scope: !432)
!452 = !DILocation(line: 127, column: 5, scope: !432)
!453 = !DILocation(line: 128, column: 1, scope: !432)
!454 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !455, file: !455, line: 193, type: !456, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!455 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!456 = !DISubroutineType(types: !457)
!457 = !{!28, !458}
!458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !459, size: 32)
!459 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !101)
!460 = !DILocalVariable(name: "a", arg: 1, scope: !454, file: !455, line: 193, type: !458)
!461 = !DILocation(line: 193, column: 39, scope: !454)
!462 = !DILocation(line: 195, column: 5, scope: !454)
!463 = !{i64 2148278701}
!464 = !DILocalVariable(name: "tmp", scope: !454, file: !455, line: 196, type: !28)
!465 = !DILocation(line: 196, column: 15, scope: !454)
!466 = !DILocation(line: 196, column: 49, scope: !454)
!467 = !DILocation(line: 196, column: 52, scope: !454)
!468 = !DILocation(line: 196, column: 32, scope: !454)
!469 = !DILocation(line: 197, column: 5, scope: !454)
!470 = !{i64 2148278741}
!471 = !DILocation(line: 198, column: 12, scope: !454)
!472 = !DILocation(line: 198, column: 5, scope: !454)
!473 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !455, file: !455, line: 428, type: !474, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!474 = !DISubroutineType(types: !475)
!475 = !{null, !476, !28}
!476 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 32)
!477 = !DILocalVariable(name: "a", arg: 1, scope: !473, file: !455, line: 428, type: !476)
!478 = !DILocation(line: 428, column: 34, scope: !473)
!479 = !DILocalVariable(name: "v", arg: 2, scope: !473, file: !455, line: 428, type: !28)
!480 = !DILocation(line: 428, column: 47, scope: !473)
!481 = !DILocation(line: 430, column: 5, scope: !473)
!482 = !{i64 2148280027}
!483 = !DILocation(line: 431, column: 23, scope: !473)
!484 = !DILocation(line: 431, column: 26, scope: !473)
!485 = !DILocation(line: 431, column: 30, scope: !473)
!486 = !DILocation(line: 431, column: 5, scope: !473)
!487 = !DILocation(line: 432, column: 5, scope: !473)
!488 = !{i64 2148280067}
!489 = !DILocation(line: 433, column: 1, scope: !473)
!490 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !455, file: !455, line: 179, type: !456, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!491 = !DILocalVariable(name: "a", arg: 1, scope: !490, file: !455, line: 179, type: !458)
!492 = !DILocation(line: 179, column: 39, scope: !490)
!493 = !DILocation(line: 181, column: 5, scope: !490)
!494 = !{i64 2148278623}
!495 = !DILocalVariable(name: "tmp", scope: !490, file: !455, line: 182, type: !28)
!496 = !DILocation(line: 182, column: 15, scope: !490)
!497 = !DILocation(line: 182, column: 49, scope: !490)
!498 = !DILocation(line: 182, column: 52, scope: !490)
!499 = !DILocation(line: 182, column: 32, scope: !490)
!500 = !DILocation(line: 183, column: 5, scope: !490)
!501 = !{i64 2148278663}
!502 = !DILocation(line: 184, column: 12, scope: !490)
!503 = !DILocation(line: 184, column: 5, scope: !490)
!504 = distinct !DISubprogram(name: "vatomic32_init", scope: !505, file: !505, line: 4190, type: !474, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!505 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!506 = !DILocalVariable(name: "a", arg: 1, scope: !504, file: !505, line: 4190, type: !476)
!507 = !DILocation(line: 4190, column: 29, scope: !504)
!508 = !DILocalVariable(name: "v", arg: 2, scope: !504, file: !505, line: 4190, type: !28)
!509 = !DILocation(line: 4190, column: 42, scope: !504)
!510 = !DILocation(line: 4192, column: 21, scope: !504)
!511 = !DILocation(line: 4192, column: 24, scope: !504)
!512 = !DILocation(line: 4192, column: 5, scope: !504)
!513 = !DILocation(line: 4193, column: 1, scope: !504)
!514 = distinct !DISubprogram(name: "vatomic32_write", scope: !455, file: !455, line: 415, type: !474, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!515 = !DILocalVariable(name: "a", arg: 1, scope: !514, file: !455, line: 415, type: !476)
!516 = !DILocation(line: 415, column: 30, scope: !514)
!517 = !DILocalVariable(name: "v", arg: 2, scope: !514, file: !455, line: 415, type: !28)
!518 = !DILocation(line: 415, column: 43, scope: !514)
!519 = !DILocation(line: 417, column: 5, scope: !514)
!520 = !{i64 2148279949}
!521 = !DILocation(line: 418, column: 23, scope: !514)
!522 = !DILocation(line: 418, column: 26, scope: !514)
!523 = !DILocation(line: 418, column: 30, scope: !514)
!524 = !DILocation(line: 418, column: 5, scope: !514)
!525 = !DILocation(line: 419, column: 5, scope: !514)
!526 = !{i64 2148279989}
!527 = !DILocation(line: 420, column: 1, scope: !514)
!528 = distinct !DISubprogram(name: "create_threads", scope: !36, file: !36, line: 91, type: !529, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!529 = !DISubroutineType(types: !530)
!530 = !{null, !34, !14, !48, !45}
!531 = !DILocalVariable(name: "threads", arg: 1, scope: !528, file: !36, line: 91, type: !34)
!532 = !DILocation(line: 91, column: 28, scope: !528)
!533 = !DILocalVariable(name: "num_threads", arg: 2, scope: !528, file: !36, line: 91, type: !14)
!534 = !DILocation(line: 91, column: 45, scope: !528)
!535 = !DILocalVariable(name: "fun", arg: 3, scope: !528, file: !36, line: 91, type: !48)
!536 = !DILocation(line: 91, column: 71, scope: !528)
!537 = !DILocalVariable(name: "bind", arg: 4, scope: !528, file: !36, line: 92, type: !45)
!538 = !DILocation(line: 92, column: 24, scope: !528)
!539 = !DILocalVariable(name: "i", scope: !528, file: !36, line: 94, type: !14)
!540 = !DILocation(line: 94, column: 13, scope: !528)
!541 = !DILocation(line: 95, column: 12, scope: !542)
!542 = distinct !DILexicalBlock(scope: !528, file: !36, line: 95, column: 5)
!543 = !DILocation(line: 95, column: 10, scope: !542)
!544 = !DILocation(line: 95, column: 17, scope: !545)
!545 = distinct !DILexicalBlock(scope: !542, file: !36, line: 95, column: 5)
!546 = !DILocation(line: 95, column: 21, scope: !545)
!547 = !DILocation(line: 95, column: 19, scope: !545)
!548 = !DILocation(line: 95, column: 5, scope: !542)
!549 = !DILocation(line: 96, column: 40, scope: !550)
!550 = distinct !DILexicalBlock(scope: !545, file: !36, line: 95, column: 39)
!551 = !DILocation(line: 96, column: 9, scope: !550)
!552 = !DILocation(line: 96, column: 17, scope: !550)
!553 = !DILocation(line: 96, column: 20, scope: !550)
!554 = !DILocation(line: 96, column: 38, scope: !550)
!555 = !DILocation(line: 97, column: 40, scope: !550)
!556 = !DILocation(line: 97, column: 9, scope: !550)
!557 = !DILocation(line: 97, column: 17, scope: !550)
!558 = !DILocation(line: 97, column: 20, scope: !550)
!559 = !DILocation(line: 97, column: 38, scope: !550)
!560 = !DILocation(line: 98, column: 40, scope: !550)
!561 = !DILocation(line: 98, column: 9, scope: !550)
!562 = !DILocation(line: 98, column: 17, scope: !550)
!563 = !DILocation(line: 98, column: 20, scope: !550)
!564 = !DILocation(line: 98, column: 38, scope: !550)
!565 = !DILocation(line: 99, column: 25, scope: !550)
!566 = !DILocation(line: 99, column: 33, scope: !550)
!567 = !DILocation(line: 99, column: 36, scope: !550)
!568 = !DILocation(line: 99, column: 55, scope: !550)
!569 = !DILocation(line: 99, column: 63, scope: !550)
!570 = !DILocation(line: 99, column: 9, scope: !550)
!571 = !DILocation(line: 100, column: 5, scope: !550)
!572 = !DILocation(line: 95, column: 35, scope: !545)
!573 = !DILocation(line: 95, column: 5, scope: !545)
!574 = distinct !{!574, !548, !575, !213}
!575 = !DILocation(line: 100, column: 5, scope: !542)
!576 = !DILocation(line: 102, column: 1, scope: !528)
!577 = distinct !DISubprogram(name: "await_threads", scope: !36, file: !36, line: 105, type: !578, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!578 = !DISubroutineType(types: !579)
!579 = !{null, !34, !14}
!580 = !DILocalVariable(name: "threads", arg: 1, scope: !577, file: !36, line: 105, type: !34)
!581 = !DILocation(line: 105, column: 27, scope: !577)
!582 = !DILocalVariable(name: "num_threads", arg: 2, scope: !577, file: !36, line: 105, type: !14)
!583 = !DILocation(line: 105, column: 44, scope: !577)
!584 = !DILocalVariable(name: "i", scope: !577, file: !36, line: 107, type: !14)
!585 = !DILocation(line: 107, column: 13, scope: !577)
!586 = !DILocation(line: 108, column: 12, scope: !587)
!587 = distinct !DILexicalBlock(scope: !577, file: !36, line: 108, column: 5)
!588 = !DILocation(line: 108, column: 10, scope: !587)
!589 = !DILocation(line: 108, column: 17, scope: !590)
!590 = distinct !DILexicalBlock(scope: !587, file: !36, line: 108, column: 5)
!591 = !DILocation(line: 108, column: 21, scope: !590)
!592 = !DILocation(line: 108, column: 19, scope: !590)
!593 = !DILocation(line: 108, column: 5, scope: !587)
!594 = !DILocation(line: 109, column: 22, scope: !595)
!595 = distinct !DILexicalBlock(scope: !590, file: !36, line: 108, column: 39)
!596 = !DILocation(line: 109, column: 30, scope: !595)
!597 = !DILocation(line: 109, column: 33, scope: !595)
!598 = !DILocation(line: 109, column: 9, scope: !595)
!599 = !DILocation(line: 110, column: 5, scope: !595)
!600 = !DILocation(line: 108, column: 35, scope: !590)
!601 = !DILocation(line: 108, column: 5, scope: !590)
!602 = distinct !{!602, !593, !603, !213}
!603 = !DILocation(line: 110, column: 5, scope: !587)
!604 = !DILocation(line: 111, column: 1, scope: !577)
!605 = distinct !DISubprogram(name: "common_run", scope: !36, file: !36, line: 51, type: !50, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!606 = !DILocalVariable(name: "args", arg: 1, scope: !605, file: !36, line: 51, type: !21)
!607 = !DILocation(line: 51, column: 18, scope: !605)
!608 = !DILocalVariable(name: "run_info", scope: !605, file: !36, line: 53, type: !34)
!609 = !DILocation(line: 53, column: 17, scope: !605)
!610 = !DILocation(line: 53, column: 42, scope: !605)
!611 = !DILocation(line: 55, column: 9, scope: !612)
!612 = distinct !DILexicalBlock(scope: !605, file: !36, line: 55, column: 9)
!613 = !DILocation(line: 55, column: 19, scope: !612)
!614 = !DILocation(line: 55, column: 9, scope: !605)
!615 = !DILocation(line: 56, column: 26, scope: !612)
!616 = !DILocation(line: 56, column: 36, scope: !612)
!617 = !DILocation(line: 56, column: 9, scope: !612)
!618 = !DILocation(line: 60, column: 12, scope: !605)
!619 = !DILocation(line: 60, column: 22, scope: !605)
!620 = !DILocation(line: 60, column: 38, scope: !605)
!621 = !DILocation(line: 60, column: 48, scope: !605)
!622 = !DILocation(line: 60, column: 30, scope: !605)
!623 = !DILocation(line: 60, column: 5, scope: !605)
!624 = distinct !DISubprogram(name: "set_cpu_affinity", scope: !36, file: !36, line: 69, type: !625, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!625 = !DISubroutineType(types: !626)
!626 = !{null, !14}
!627 = !DILocalVariable(name: "target_cpu", arg: 1, scope: !624, file: !36, line: 69, type: !14)
!628 = !DILocation(line: 69, column: 26, scope: !624)
!629 = !DILocation(line: 86, column: 5, scope: !624)
!630 = !DILocation(line: 86, column: 5, scope: !631)
!631 = distinct !DILexicalBlock(scope: !624, file: !36, line: 86, column: 5)
!632 = !DILocation(line: 86, column: 5, scope: !633)
!633 = distinct !DILexicalBlock(scope: !631, file: !36, line: 86, column: 5)
!634 = !DILocation(line: 86, column: 5, scope: !635)
!635 = distinct !DILexicalBlock(scope: !633, file: !36, line: 86, column: 5)
!636 = !DILocation(line: 88, column: 1, scope: !624)
