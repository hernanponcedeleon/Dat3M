; ModuleID = '/opt/libvsync/test/spinlock/mcslock.c'
source_filename = "/opt/libvsync/test/spinlock/mcslock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.mcslock_s = type { %struct.vatomicptr_s, [124 x i8] }
%struct.vatomicptr_s = type { ptr }
%struct.mcs_node_s = type { %struct.vatomicptr_s, %struct.vatomic32_s, [120 x i8] }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !66
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !33
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !40
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !45
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 1 + 0)\00", align 1, !dbg !49
@lock = dso_local global %struct.mcslock_s { %struct.vatomicptr_s zeroinitializer, [124 x i8] undef }, align 128, !dbg !54
@nodes = dso_local global [3 x %struct.mcs_node_s] zeroinitializer, align 128, !dbg !61

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !76 {
  ret void, !dbg !79
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !80 {
  ret void, !dbg !81
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !82 {
  ret void, !dbg !83
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !84 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !85
  %2 = add i32 %1, 1, !dbg !85
  store i32 %2, ptr @g_cs_x, align 4, !dbg !85
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !86
  %4 = add i32 %3, 1, !dbg !86
  store i32 %4, ptr @g_cs_y, align 4, !dbg !86
  ret void, !dbg !87
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !88 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !89
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !89
  %3 = icmp eq i32 %1, %2, !dbg !89
  br i1 %3, label %4, label %5, !dbg !92

4:                                                ; preds = %0
  br label %6, !dbg !92

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !89
  unreachable, !dbg !89

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !93
  %8 = icmp eq i32 %7, 4, !dbg !93
  br i1 %8, label %9, label %10, !dbg !96

9:                                                ; preds = %6
  br label %11, !dbg !96

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !93
  unreachable, !dbg !93

11:                                               ; preds = %9
  ret void, !dbg !97
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !98 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !103, !DIExpression(), !108)
  call void @init(), !dbg !109
    #dbg_declare(ptr %3, !110, !DIExpression(), !112)
  store i32 0, ptr %3, align 4, !dbg !112
  br label %5, !dbg !113

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !114
  %7 = icmp ult i32 %6, 3, !dbg !116
  br i1 %7, label %8, label %17, !dbg !117

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !118
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !120
  %11 = load i32, ptr %3, align 4, !dbg !121
  %12 = inttoptr i32 %11 to ptr, !dbg !122
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !123
  br label %14, !dbg !124

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !125
  %16 = add i32 %15, 1, !dbg !125
  store i32 %16, ptr %3, align 4, !dbg !125
  br label %5, !dbg !126, !llvm.loop !127

17:                                               ; preds = %5
  call void @post(), !dbg !130
    #dbg_declare(ptr %4, !131, !DIExpression(), !133)
  store i32 0, ptr %4, align 4, !dbg !133
  br label %18, !dbg !134

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !135
  %20 = icmp ult i32 %19, 3, !dbg !137
  br i1 %20, label %21, label %29, !dbg !138

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !139
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !141
  %24 = load i32, ptr %23, align 4, !dbg !141
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !142
  br label %26, !dbg !143

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !144
  %28 = add i32 %27, 1, !dbg !144
  store i32 %28, ptr %4, align 4, !dbg !144
  br label %18, !dbg !145, !llvm.loop !146

29:                                               ; preds = %18
  call void @check(), !dbg !148
  call void @fini(), !dbg !149
  ret i32 0, !dbg !150
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !151 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !154, !DIExpression(), !155)
    #dbg_declare(ptr %3, !156, !DIExpression(), !157)
  %7 = load ptr, ptr %2, align 4, !dbg !158
  %8 = ptrtoint ptr %7 to i32, !dbg !159
  store i32 %8, ptr %3, align 4, !dbg !157
    #dbg_declare(ptr %4, !160, !DIExpression(), !162)
  store i32 0, ptr %4, align 4, !dbg !162
  br label %9, !dbg !163

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !164
  %11 = icmp eq i32 %10, 0, !dbg !166
  br i1 %11, label %21, label %12, !dbg !167

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !168
  %14 = icmp eq i32 %13, 1, !dbg !168
  br i1 %14, label %15, label %19, !dbg !168

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !168
  %17 = add i32 %16, 1, !dbg !168
  %18 = icmp ult i32 %17, 2, !dbg !168
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !169
  br label %21, !dbg !167

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !170

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !171, !DIExpression(), !174)
  store i32 0, ptr %5, align 4, !dbg !174
  br label %24, !dbg !175

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !176
  %26 = icmp eq i32 %25, 0, !dbg !178
  br i1 %26, label %36, label %27, !dbg !179

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !180
  %29 = icmp eq i32 %28, 1, !dbg !180
  br i1 %29, label %30, label %34, !dbg !180

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !180
  %32 = add i32 %31, 1, !dbg !180
  %33 = icmp ult i32 %32, 1, !dbg !180
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !181
  br label %36, !dbg !179

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !182

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !183
  call void @acquire(i32 noundef %39), !dbg !185
  call void @cs(), !dbg !186
  br label %40, !dbg !187

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !188
  %42 = add nsw i32 %41, 1, !dbg !188
  store i32 %42, ptr %5, align 4, !dbg !188
  br label %24, !dbg !189, !llvm.loop !190

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !192, !DIExpression(), !194)
  store i32 0, ptr %6, align 4, !dbg !194
  br label %44, !dbg !195

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !196
  %46 = icmp eq i32 %45, 0, !dbg !198
  br i1 %46, label %56, label %47, !dbg !199

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !200
  %49 = icmp eq i32 %48, 1, !dbg !200
  br i1 %49, label %50, label %54, !dbg !200

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !200
  %52 = add i32 %51, 1, !dbg !200
  %53 = icmp ult i32 %52, 1, !dbg !200
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !201
  br label %56, !dbg !199

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !202

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !203
  call void @release(i32 noundef %59), !dbg !205
  br label %60, !dbg !206

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !207
  %62 = add nsw i32 %61, 1, !dbg !207
  store i32 %62, ptr %6, align 4, !dbg !207
  br label %44, !dbg !208, !llvm.loop !209

63:                                               ; preds = %56
  br label %64, !dbg !211

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !212
  %66 = add nsw i32 %65, 1, !dbg !212
  store i32 %66, ptr %4, align 4, !dbg !212
  br label %9, !dbg !213, !llvm.loop !214

67:                                               ; preds = %21
  ret ptr null, !dbg !216
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !217 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !220, !DIExpression(), !221)
  %4 = load i32, ptr %2, align 4, !dbg !222
  %5 = icmp eq i32 %4, 2, !dbg !224
  br i1 %5, label %6, label %13, !dbg !225

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !226, !DIExpression(), !230)
  %7 = load i32, ptr %2, align 4, !dbg !231
  %8 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i32 0, i32 %7, !dbg !232
  %9 = call zeroext i1 @mcslock_tryacquire(ptr noundef @lock, ptr noundef %8), !dbg !233
  %10 = zext i1 %9 to i8, !dbg !230
  store i8 %10, ptr %3, align 1, !dbg !230
  %11 = load i8, ptr %3, align 1, !dbg !234
  %12 = trunc i8 %11 to i1, !dbg !234
  call void @verification_assume(i1 noundef zeroext %12), !dbg !235
  br label %16, !dbg !236

13:                                               ; preds = %1
  %14 = load i32, ptr %2, align 4, !dbg !237
  %15 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i32 0, i32 %14, !dbg !239
  call void @mcslock_acquire(ptr noundef @lock, ptr noundef %15), !dbg !240
  br label %16

16:                                               ; preds = %13, %6
  ret void, !dbg !241
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @mcslock_tryacquire(ptr noundef %0, ptr noundef %1) #0 !dbg !242 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !246, !DIExpression(), !247)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !248, !DIExpression(), !249)
    #dbg_declare(ptr %5, !250, !DIExpression(), !251)
  %6 = load ptr, ptr %4, align 4, !dbg !252
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !253
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !254
  %8 = load ptr, ptr %4, align 4, !dbg !255
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !256
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !257
  %10 = load ptr, ptr %3, align 4, !dbg !258
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !259
  %12 = load ptr, ptr %4, align 4, !dbg !260
  %13 = call ptr @vatomicptr_cmpxchg(ptr noundef %11, ptr noundef null, ptr noundef %12), !dbg !261
  store ptr %13, ptr %5, align 4, !dbg !262
  %14 = load ptr, ptr %5, align 4, !dbg !263
  %15 = icmp eq ptr %14, null, !dbg !264
  ret i1 %15, !dbg !265
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_assume(i1 noundef zeroext %0) #0 !dbg !266 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !270, !DIExpression(), !271)
  br label %4, !dbg !272

4:                                                ; preds = %1
  br label %5, !dbg !273

5:                                                ; preds = %4
  %6 = load i8, ptr %2, align 1, !dbg !275
  %7 = trunc i8 %6 to i1, !dbg !275
  br label %8, !dbg !275

8:                                                ; preds = %5
  br label %9, !dbg !277

9:                                                ; preds = %8
  br label %10, !dbg !275

10:                                               ; preds = %9
  br label %11, !dbg !273

11:                                               ; preds = %10
  ret void, !dbg !279
}

; Function Attrs: noinline nounwind optnone
define internal void @mcslock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !280 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !283, !DIExpression(), !284)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !285, !DIExpression(), !286)
    #dbg_declare(ptr %5, !287, !DIExpression(), !288)
  %6 = load ptr, ptr %4, align 4, !dbg !289
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !290
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !291
  %8 = load ptr, ptr %4, align 4, !dbg !292
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !293
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !294
  %10 = load ptr, ptr %3, align 4, !dbg !295
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !296
  %12 = load ptr, ptr %4, align 4, !dbg !297
  %13 = call ptr @vatomicptr_xchg(ptr noundef %11, ptr noundef %12), !dbg !298
  store ptr %13, ptr %5, align 4, !dbg !299
  %14 = load ptr, ptr %5, align 4, !dbg !300
  %15 = icmp ne ptr %14, null, !dbg !300
  br i1 %15, label %16, label %23, !dbg !302

16:                                               ; preds = %2
  %17 = load ptr, ptr %5, align 4, !dbg !303
  %18 = getelementptr inbounds %struct.mcs_node_s, ptr %17, i32 0, i32 0, !dbg !305
  %19 = load ptr, ptr %4, align 4, !dbg !306
  call void @vatomicptr_write_rel(ptr noundef %18, ptr noundef %19), !dbg !307
  %20 = load ptr, ptr %4, align 4, !dbg !308
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 1, !dbg !309
  %22 = call i32 @vatomic32_await_eq_acq(ptr noundef %21, i32 noundef 0), !dbg !310
  br label %23, !dbg !311

23:                                               ; preds = %16, %2
  ret void, !dbg !312
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !313 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !314, !DIExpression(), !315)
  %3 = load i32, ptr %2, align 4, !dbg !316
  %4 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i32 0, i32 %3, !dbg !317
  call void @mcslock_release(ptr noundef @lock, ptr noundef %4), !dbg !318
  ret void, !dbg !319
}

; Function Attrs: noinline nounwind optnone
define internal void @mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !320 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !321, !DIExpression(), !322)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !323, !DIExpression(), !324)
    #dbg_declare(ptr %5, !325, !DIExpression(), !326)
  %6 = load ptr, ptr %4, align 4, !dbg !327
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !329
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !330
  %9 = icmp eq ptr %8, null, !dbg !331
  br i1 %9, label %10, label %23, !dbg !332

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 4, !dbg !333
  %12 = getelementptr inbounds %struct.mcslock_s, ptr %11, i32 0, i32 0, !dbg !335
  %13 = load ptr, ptr %4, align 4, !dbg !336
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !337
  store ptr %14, ptr %5, align 4, !dbg !338
  %15 = load ptr, ptr %5, align 4, !dbg !339
  %16 = load ptr, ptr %4, align 4, !dbg !341
  %17 = icmp eq ptr %15, %16, !dbg !342
  br i1 %17, label %18, label %19, !dbg !343

18:                                               ; preds = %10
  br label %29, !dbg !344

19:                                               ; preds = %10
  %20 = load ptr, ptr %4, align 4, !dbg !346
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 0, !dbg !347
  %22 = call ptr @vatomicptr_await_neq_rlx(ptr noundef %21, ptr noundef null), !dbg !348
  br label %23, !dbg !349

23:                                               ; preds = %19, %2
  %24 = load ptr, ptr %4, align 4, !dbg !350
  %25 = getelementptr inbounds %struct.mcs_node_s, ptr %24, i32 0, i32 0, !dbg !351
  %26 = call ptr @vatomicptr_read_acq(ptr noundef %25), !dbg !352
  store ptr %26, ptr %5, align 4, !dbg !353
  %27 = load ptr, ptr %5, align 4, !dbg !354
  %28 = getelementptr inbounds %struct.mcs_node_s, ptr %27, i32 0, i32 1, !dbg !355
  call void @vatomic32_write_rel(ptr noundef %28, i32 noundef 0), !dbg !356
  br label %29, !dbg !357

29:                                               ; preds = %23, %18
  ret void, !dbg !357
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !358 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !363, !DIExpression(), !364)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !365, !DIExpression(), !366)
  %5 = load ptr, ptr %4, align 4, !dbg !367
  %6 = load ptr, ptr %3, align 4, !dbg !368
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !369
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !370, !srcloc !371
  ret void, !dbg !372
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !373 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !377, !DIExpression(), !378)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !379, !DIExpression(), !380)
  %5 = load i32, ptr %4, align 4, !dbg !381
  %6 = load ptr, ptr %3, align 4, !dbg !382
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !383
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !384, !srcloc !385
  ret void, !dbg !386
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !387 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !390, !DIExpression(), !391)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !392, !DIExpression(), !393)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !394, !DIExpression(), !395)
    #dbg_declare(ptr %7, !396, !DIExpression(), !397)
    #dbg_declare(ptr %8, !398, !DIExpression(), !399)
  %9 = load ptr, ptr %6, align 4, !dbg !400
  %10 = load ptr, ptr %5, align 4, !dbg !401
  %11 = load ptr, ptr %4, align 4, !dbg !402
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !403
  %13 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0Admb ish \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !404, !srcloc !405
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !404
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !404
  store ptr %14, ptr %7, align 4, !dbg !404
  store i32 %15, ptr %8, align 4, !dbg !404
  %16 = load ptr, ptr %7, align 4, !dbg !406
  ret ptr %16, !dbg !407
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !408 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !411, !DIExpression(), !412)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !413, !DIExpression(), !414)
    #dbg_declare(ptr %5, !415, !DIExpression(), !416)
    #dbg_declare(ptr %6, !417, !DIExpression(), !418)
  %7 = load ptr, ptr %4, align 4, !dbg !419
  %8 = load ptr, ptr %3, align 4, !dbg !420
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !421
  %10 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $3\0Astrex $1, $2, $3\0Acmp $1, #0 \0Abne 1b\0Admb ish \0A", "=&r,=&r,r,*Q,~{memory},~{cc}"(ptr %7, ptr elementtype(ptr) %9) #5, !dbg !422, !srcloc !423
  %11 = extractvalue { ptr, i32 } %10, 0, !dbg !422
  %12 = extractvalue { ptr, i32 } %10, 1, !dbg !422
  store ptr %11, ptr %5, align 4, !dbg !422
  store i32 %12, ptr %6, align 4, !dbg !422
  %13 = load ptr, ptr %5, align 4, !dbg !424
  ret ptr %13, !dbg !425
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !426 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !427, !DIExpression(), !428)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !429, !DIExpression(), !430)
  %5 = load ptr, ptr %4, align 4, !dbg !431
  %6 = load ptr, ptr %3, align 4, !dbg !432
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !433
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !434, !srcloc !435
  ret void, !dbg !436
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !437 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !443, !DIExpression(), !444)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !445, !DIExpression(), !446)
    #dbg_declare(ptr %5, !447, !DIExpression(), !448)
  %7 = load i32, ptr %4, align 4, !dbg !449
  store i32 %7, ptr %5, align 4, !dbg !448
    #dbg_declare(ptr %6, !450, !DIExpression(), !451)
  store i32 0, ptr %6, align 4, !dbg !451
  br label %8, !dbg !452

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4, !dbg !452
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !452
  store i32 %10, ptr %6, align 4, !dbg !452
  %11 = load i32, ptr %4, align 4, !dbg !452
  %12 = icmp ne i32 %10, %11, !dbg !452
  br i1 %12, label %13, label %15, !dbg !452

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !453, !srcloc !455
  %14 = load i32, ptr %6, align 4, !dbg !456
  store i32 %14, ptr %5, align 4, !dbg !457
  br label %8, !dbg !452, !llvm.loop !458

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4, !dbg !460
  ret i32 %16, !dbg !461
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !462 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !465, !DIExpression(), !466)
    #dbg_declare(ptr %3, !467, !DIExpression(), !468)
  %4 = load ptr, ptr %2, align 4, !dbg !469
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !470
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !471, !srcloc !472
  store i32 %6, ptr %3, align 4, !dbg !471
  %7 = load i32, ptr %3, align 4, !dbg !473
  ret i32 %7, !dbg !474
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !475 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !480, !DIExpression(), !481)
    #dbg_declare(ptr %3, !482, !DIExpression(), !483)
  %4 = load ptr, ptr %2, align 4, !dbg !484
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !485
  %6 = call ptr asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !486, !srcloc !487
  store ptr %6, ptr %3, align 4, !dbg !486
  %7 = load ptr, ptr %3, align 4, !dbg !488
  ret ptr %7, !dbg !489
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !490 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !491, !DIExpression(), !492)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !493, !DIExpression(), !494)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !495, !DIExpression(), !496)
    #dbg_declare(ptr %7, !497, !DIExpression(), !498)
    #dbg_declare(ptr %8, !499, !DIExpression(), !500)
  %9 = load ptr, ptr %6, align 4, !dbg !501
  %10 = load ptr, ptr %5, align 4, !dbg !502
  %11 = load ptr, ptr %4, align 4, !dbg !503
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !504
  %13 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !505, !srcloc !506
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !505
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !505
  store ptr %14, ptr %7, align 4, !dbg !505
  store i32 %15, ptr %8, align 4, !dbg !505
  %16 = load ptr, ptr %7, align 4, !dbg !507
  ret ptr %16, !dbg !508
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_neq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !509 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !512, !DIExpression(), !513)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !514, !DIExpression(), !515)
    #dbg_declare(ptr %5, !516, !DIExpression(), !517)
  store ptr null, ptr %5, align 4, !dbg !517
  br label %6, !dbg !518

6:                                                ; preds = %12, %2
  %7 = load ptr, ptr %3, align 4, !dbg !518
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !518
  store ptr %8, ptr %5, align 4, !dbg !518
  %9 = load ptr, ptr %5, align 4, !dbg !518
  %10 = load ptr, ptr %4, align 4, !dbg !518
  %11 = icmp eq ptr %9, %10, !dbg !518
  br i1 %11, label %12, label %13, !dbg !518

12:                                               ; preds = %6
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !519, !srcloc !521
  br label %6, !dbg !518, !llvm.loop !522

13:                                               ; preds = %6
  %14 = load ptr, ptr %5, align 4, !dbg !524
  ret ptr %14, !dbg !525
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !526 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !527, !DIExpression(), !528)
    #dbg_declare(ptr %3, !529, !DIExpression(), !530)
  %4 = load ptr, ptr %2, align 4, !dbg !531
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !532
  %6 = call ptr asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !533, !srcloc !534
  store ptr %6, ptr %3, align 4, !dbg !533
  %7 = load ptr, ptr %3, align 4, !dbg !535
  ret ptr %7, !dbg !536
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !537 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !538, !DIExpression(), !539)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !540, !DIExpression(), !541)
  %5 = load i32, ptr %4, align 4, !dbg !542
  %6 = load ptr, ptr %3, align 4, !dbg !543
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !544
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !545, !srcloc !546
  ret void, !dbg !547
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!68, !69, !70, !71, !72, !73, !74}
!llvm.ident = !{!75}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !35, line: 105, type: !27, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !32, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/mcslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "a6d4c87bdce0c5f57192e026bf4335ff")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcs_node_t", file: !13, line: 35, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/mcslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9d99c35ff9bf408394d7b0e7228e6dd0")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcs_node_s", file: !13, line: 32, size: 1024, align: 1024, elements: !15)
!15 = !{!16, !22}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !14, file: !13, line: 33, baseType: !17, size: 32, align: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !19)
!18 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 32, align: 32, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !14, file: !13, line: 34, baseType: !23, size: 32, align: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !18, line: 35, baseType: !24)
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !18, line: 33, size: 32, align: 32, elements: !25)
!25 = !{!26}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !24, file: !18, line: 34, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !28)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !29, line: 26, baseType: !30)
!29 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !31, line: 42, baseType: !10)
!31 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!32 = !{!33, !40, !45, !49, !54, !61, !0, !66}
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !35, line: 117, type: !36, isLocal: true, isDefinition: true)
!35 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 136, elements: !38)
!37 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!38 = !{!39}
!39 = !DISubrange(count: 17)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !35, line: 117, type: !42, isLocal: true, isDefinition: true)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 408, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 51)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(scope: null, file: !35, line: 117, type: !47, isLocal: true, isDefinition: true)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 136, elements: !38)
!48 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !37)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(scope: null, file: !35, line: 118, type: !51, isLocal: true, isDefinition: true)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 176, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 22)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !56, line: 11, type: !57, isLocal: false, isDefinition: true)
!56 = !DIFile(filename: "libvsync/test/spinlock/mcslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "a6d4c87bdce0c5f57192e026bf4335ff")
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcslock_t", file: !13, line: 40, baseType: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcslock_s", file: !13, line: 38, size: 1024, align: 1024, elements: !59)
!59 = !{!60}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !58, file: !13, line: 39, baseType: !17, size: 32, align: 32)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !56, line: 12, type: !63, isLocal: false, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 3072, align: 1024, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 3)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !35, line: 106, type: !27, isLocal: true, isDefinition: true)
!68 = !{i32 7, !"Dwarf Version", i32 5}
!69 = !{i32 2, !"Debug Info Version", i32 3}
!70 = !{i32 1, !"wchar_size", i32 4}
!71 = !{i32 1, !"min_enum_size", i32 4}
!72 = !{i32 8, !"PIC Level", i32 2}
!73 = !{i32 7, !"PIE Level", i32 2}
!74 = !{i32 7, !"frame-pointer", i32 2}
!75 = !{!"Debian clang version 19.1.7 (3+b1)"}
!76 = distinct !DISubprogram(name: "init", scope: !35, file: !35, line: 73, type: !77, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!77 = !DISubroutineType(types: !78)
!78 = !{null}
!79 = !DILocation(line: 75, column: 1, scope: !76)
!80 = distinct !DISubprogram(name: "post", scope: !35, file: !35, line: 82, type: !77, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!81 = !DILocation(line: 84, column: 1, scope: !80)
!82 = distinct !DISubprogram(name: "fini", scope: !35, file: !35, line: 91, type: !77, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!83 = !DILocation(line: 93, column: 1, scope: !82)
!84 = distinct !DISubprogram(name: "cs", scope: !35, file: !35, line: 109, type: !77, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!85 = !DILocation(line: 111, column: 11, scope: !84)
!86 = !DILocation(line: 112, column: 11, scope: !84)
!87 = !DILocation(line: 113, column: 1, scope: !84)
!88 = distinct !DISubprogram(name: "check", scope: !35, file: !35, line: 115, type: !77, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!89 = !DILocation(line: 117, column: 5, scope: !90)
!90 = distinct !DILexicalBlock(scope: !91, file: !35, line: 117, column: 5)
!91 = distinct !DILexicalBlock(scope: !88, file: !35, line: 117, column: 5)
!92 = !DILocation(line: 117, column: 5, scope: !91)
!93 = !DILocation(line: 118, column: 5, scope: !94)
!94 = distinct !DILexicalBlock(scope: !95, file: !35, line: 118, column: 5)
!95 = distinct !DILexicalBlock(scope: !88, file: !35, line: 118, column: 5)
!96 = !DILocation(line: 118, column: 5, scope: !95)
!97 = !DILocation(line: 119, column: 1, scope: !88)
!98 = distinct !DISubprogram(name: "main", scope: !35, file: !35, line: 145, type: !99, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !102)
!99 = !DISubroutineType(types: !100)
!100 = !{!101}
!101 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!102 = !{}
!103 = !DILocalVariable(name: "t", scope: !98, file: !35, line: 147, type: !104)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !105, size: 96, elements: !64)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !106, line: 27, baseType: !107)
!106 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!107 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!108 = !DILocation(line: 147, column: 15, scope: !98)
!109 = !DILocation(line: 154, column: 5, scope: !98)
!110 = !DILocalVariable(name: "i", scope: !111, file: !35, line: 156, type: !6)
!111 = distinct !DILexicalBlock(scope: !98, file: !35, line: 156, column: 5)
!112 = !DILocation(line: 156, column: 21, scope: !111)
!113 = !DILocation(line: 156, column: 10, scope: !111)
!114 = !DILocation(line: 156, column: 28, scope: !115)
!115 = distinct !DILexicalBlock(scope: !111, file: !35, line: 156, column: 5)
!116 = !DILocation(line: 156, column: 30, scope: !115)
!117 = !DILocation(line: 156, column: 5, scope: !111)
!118 = !DILocation(line: 157, column: 33, scope: !119)
!119 = distinct !DILexicalBlock(scope: !115, file: !35, line: 156, column: 47)
!120 = !DILocation(line: 157, column: 31, scope: !119)
!121 = !DILocation(line: 157, column: 53, scope: !119)
!122 = !DILocation(line: 157, column: 45, scope: !119)
!123 = !DILocation(line: 157, column: 15, scope: !119)
!124 = !DILocation(line: 158, column: 5, scope: !119)
!125 = !DILocation(line: 156, column: 43, scope: !115)
!126 = !DILocation(line: 156, column: 5, scope: !115)
!127 = distinct !{!127, !117, !128, !129}
!128 = !DILocation(line: 158, column: 5, scope: !111)
!129 = !{!"llvm.loop.mustprogress"}
!130 = !DILocation(line: 160, column: 5, scope: !98)
!131 = !DILocalVariable(name: "i", scope: !132, file: !35, line: 162, type: !6)
!132 = distinct !DILexicalBlock(scope: !98, file: !35, line: 162, column: 5)
!133 = !DILocation(line: 162, column: 21, scope: !132)
!134 = !DILocation(line: 162, column: 10, scope: !132)
!135 = !DILocation(line: 162, column: 28, scope: !136)
!136 = distinct !DILexicalBlock(scope: !132, file: !35, line: 162, column: 5)
!137 = !DILocation(line: 162, column: 30, scope: !136)
!138 = !DILocation(line: 162, column: 5, scope: !132)
!139 = !DILocation(line: 163, column: 30, scope: !140)
!140 = distinct !DILexicalBlock(scope: !136, file: !35, line: 162, column: 47)
!141 = !DILocation(line: 163, column: 28, scope: !140)
!142 = !DILocation(line: 163, column: 15, scope: !140)
!143 = !DILocation(line: 164, column: 5, scope: !140)
!144 = !DILocation(line: 162, column: 43, scope: !136)
!145 = !DILocation(line: 162, column: 5, scope: !136)
!146 = distinct !{!146, !138, !147, !129}
!147 = !DILocation(line: 164, column: 5, scope: !132)
!148 = !DILocation(line: 171, column: 5, scope: !98)
!149 = !DILocation(line: 172, column: 5, scope: !98)
!150 = !DILocation(line: 174, column: 5, scope: !98)
!151 = distinct !DISubprogram(name: "run", scope: !35, file: !35, line: 123, type: !152, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!152 = !DISubroutineType(types: !153)
!153 = !{!5, !5}
!154 = !DILocalVariable(name: "arg", arg: 1, scope: !151, file: !35, line: 123, type: !5)
!155 = !DILocation(line: 123, column: 11, scope: !151)
!156 = !DILocalVariable(name: "tid", scope: !151, file: !35, line: 125, type: !27)
!157 = !DILocation(line: 125, column: 15, scope: !151)
!158 = !DILocation(line: 125, column: 33, scope: !151)
!159 = !DILocation(line: 125, column: 21, scope: !151)
!160 = !DILocalVariable(name: "i", scope: !161, file: !35, line: 129, type: !101)
!161 = distinct !DILexicalBlock(scope: !151, file: !35, line: 129, column: 5)
!162 = !DILocation(line: 129, column: 14, scope: !161)
!163 = !DILocation(line: 129, column: 10, scope: !161)
!164 = !DILocation(line: 129, column: 21, scope: !165)
!165 = distinct !DILexicalBlock(scope: !161, file: !35, line: 129, column: 5)
!166 = !DILocation(line: 129, column: 23, scope: !165)
!167 = !DILocation(line: 129, column: 28, scope: !165)
!168 = !DILocation(line: 129, column: 31, scope: !165)
!169 = !DILocation(line: 0, scope: !165)
!170 = !DILocation(line: 129, column: 5, scope: !161)
!171 = !DILocalVariable(name: "j", scope: !172, file: !35, line: 133, type: !101)
!172 = distinct !DILexicalBlock(scope: !173, file: !35, line: 133, column: 9)
!173 = distinct !DILexicalBlock(scope: !165, file: !35, line: 129, column: 63)
!174 = !DILocation(line: 133, column: 18, scope: !172)
!175 = !DILocation(line: 133, column: 14, scope: !172)
!176 = !DILocation(line: 133, column: 25, scope: !177)
!177 = distinct !DILexicalBlock(scope: !172, file: !35, line: 133, column: 9)
!178 = !DILocation(line: 133, column: 27, scope: !177)
!179 = !DILocation(line: 133, column: 32, scope: !177)
!180 = !DILocation(line: 133, column: 35, scope: !177)
!181 = !DILocation(line: 0, scope: !177)
!182 = !DILocation(line: 133, column: 9, scope: !172)
!183 = !DILocation(line: 134, column: 21, scope: !184)
!184 = distinct !DILexicalBlock(scope: !177, file: !35, line: 133, column: 67)
!185 = !DILocation(line: 134, column: 13, scope: !184)
!186 = !DILocation(line: 135, column: 13, scope: !184)
!187 = !DILocation(line: 136, column: 9, scope: !184)
!188 = !DILocation(line: 133, column: 63, scope: !177)
!189 = !DILocation(line: 133, column: 9, scope: !177)
!190 = distinct !{!190, !182, !191, !129}
!191 = !DILocation(line: 136, column: 9, scope: !172)
!192 = !DILocalVariable(name: "j", scope: !193, file: !35, line: 137, type: !101)
!193 = distinct !DILexicalBlock(scope: !173, file: !35, line: 137, column: 9)
!194 = !DILocation(line: 137, column: 18, scope: !193)
!195 = !DILocation(line: 137, column: 14, scope: !193)
!196 = !DILocation(line: 137, column: 25, scope: !197)
!197 = distinct !DILexicalBlock(scope: !193, file: !35, line: 137, column: 9)
!198 = !DILocation(line: 137, column: 27, scope: !197)
!199 = !DILocation(line: 137, column: 32, scope: !197)
!200 = !DILocation(line: 137, column: 35, scope: !197)
!201 = !DILocation(line: 0, scope: !197)
!202 = !DILocation(line: 137, column: 9, scope: !193)
!203 = !DILocation(line: 138, column: 21, scope: !204)
!204 = distinct !DILexicalBlock(scope: !197, file: !35, line: 137, column: 67)
!205 = !DILocation(line: 138, column: 13, scope: !204)
!206 = !DILocation(line: 139, column: 9, scope: !204)
!207 = !DILocation(line: 137, column: 63, scope: !197)
!208 = !DILocation(line: 137, column: 9, scope: !197)
!209 = distinct !{!209, !202, !210, !129}
!210 = !DILocation(line: 139, column: 9, scope: !193)
!211 = !DILocation(line: 140, column: 5, scope: !173)
!212 = !DILocation(line: 129, column: 59, scope: !165)
!213 = !DILocation(line: 129, column: 5, scope: !165)
!214 = distinct !{!214, !170, !215, !129}
!215 = !DILocation(line: 140, column: 5, scope: !161)
!216 = !DILocation(line: 141, column: 5, scope: !151)
!217 = distinct !DISubprogram(name: "acquire", scope: !56, file: !56, line: 15, type: !218, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !102)
!218 = !DISubroutineType(types: !219)
!219 = !{null, !27}
!220 = !DILocalVariable(name: "tid", arg: 1, scope: !217, file: !56, line: 15, type: !27)
!221 = !DILocation(line: 15, column: 19, scope: !217)
!222 = !DILocation(line: 17, column: 9, scope: !223)
!223 = distinct !DILexicalBlock(scope: !217, file: !56, line: 17, column: 9)
!224 = !DILocation(line: 17, column: 13, scope: !223)
!225 = !DILocation(line: 17, column: 9, scope: !217)
!226 = !DILocalVariable(name: "acquired", scope: !227, file: !56, line: 19, type: !228)
!227 = distinct !DILexicalBlock(scope: !223, file: !56, line: 17, column: 30)
!228 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !229)
!229 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!230 = !DILocation(line: 19, column: 17, scope: !227)
!231 = !DILocation(line: 19, column: 61, scope: !227)
!232 = !DILocation(line: 19, column: 55, scope: !227)
!233 = !DILocation(line: 19, column: 28, scope: !227)
!234 = !DILocation(line: 20, column: 29, scope: !227)
!235 = !DILocation(line: 20, column: 9, scope: !227)
!236 = !DILocation(line: 24, column: 5, scope: !227)
!237 = !DILocation(line: 25, column: 39, scope: !238)
!238 = distinct !DILexicalBlock(scope: !223, file: !56, line: 24, column: 12)
!239 = !DILocation(line: 25, column: 33, scope: !238)
!240 = !DILocation(line: 25, column: 9, scope: !238)
!241 = !DILocation(line: 27, column: 1, scope: !217)
!242 = distinct !DISubprogram(name: "mcslock_tryacquire", scope: !13, file: !13, line: 70, type: !243, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!243 = !DISubroutineType(types: !244)
!244 = !{!228, !245, !11}
!245 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!246 = !DILocalVariable(name: "l", arg: 1, scope: !242, file: !13, line: 70, type: !245)
!247 = !DILocation(line: 70, column: 31, scope: !242)
!248 = !DILocalVariable(name: "node", arg: 2, scope: !242, file: !13, line: 70, type: !11)
!249 = !DILocation(line: 70, column: 46, scope: !242)
!250 = !DILocalVariable(name: "pred", scope: !242, file: !13, line: 72, type: !11)
!251 = !DILocation(line: 72, column: 17, scope: !242)
!252 = !DILocation(line: 74, column: 27, scope: !242)
!253 = !DILocation(line: 74, column: 33, scope: !242)
!254 = !DILocation(line: 74, column: 5, scope: !242)
!255 = !DILocation(line: 75, column: 26, scope: !242)
!256 = !DILocation(line: 75, column: 32, scope: !242)
!257 = !DILocation(line: 75, column: 5, scope: !242)
!258 = !DILocation(line: 77, column: 46, scope: !242)
!259 = !DILocation(line: 77, column: 49, scope: !242)
!260 = !DILocation(line: 77, column: 61, scope: !242)
!261 = !DILocation(line: 77, column: 26, scope: !242)
!262 = !DILocation(line: 77, column: 10, scope: !242)
!263 = !DILocation(line: 79, column: 12, scope: !242)
!264 = !DILocation(line: 79, column: 17, scope: !242)
!265 = !DILocation(line: 79, column: 5, scope: !242)
!266 = distinct !DISubprogram(name: "verification_assume", scope: !267, file: !267, line: 123, type: !268, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!267 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7b349c248d8aa7b62da053a39a09a5cc")
!268 = !DISubroutineType(types: !269)
!269 = !{null, !228}
!270 = !DILocalVariable(name: "condition", arg: 1, scope: !266, file: !267, line: 123, type: !228)
!271 = !DILocation(line: 123, column: 29, scope: !266)
!272 = !DILocation(line: 125, column: 5, scope: !266)
!273 = !DILocation(line: 125, column: 5, scope: !274)
!274 = distinct !DILexicalBlock(scope: !266, file: !267, line: 125, column: 5)
!275 = !DILocation(line: 125, column: 5, scope: !276)
!276 = distinct !DILexicalBlock(scope: !274, file: !267, line: 125, column: 5)
!277 = !DILocation(line: 125, column: 5, scope: !278)
!278 = distinct !DILexicalBlock(scope: !276, file: !267, line: 125, column: 5)
!279 = !DILocation(line: 126, column: 1, scope: !266)
!280 = distinct !DISubprogram(name: "mcslock_acquire", scope: !13, file: !13, line: 89, type: !281, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!281 = !DISubroutineType(types: !282)
!282 = !{null, !245, !11}
!283 = !DILocalVariable(name: "l", arg: 1, scope: !280, file: !13, line: 89, type: !245)
!284 = !DILocation(line: 89, column: 28, scope: !280)
!285 = !DILocalVariable(name: "node", arg: 2, scope: !280, file: !13, line: 89, type: !11)
!286 = !DILocation(line: 89, column: 43, scope: !280)
!287 = !DILocalVariable(name: "pred", scope: !280, file: !13, line: 91, type: !11)
!288 = !DILocation(line: 91, column: 17, scope: !280)
!289 = !DILocation(line: 93, column: 27, scope: !280)
!290 = !DILocation(line: 93, column: 33, scope: !280)
!291 = !DILocation(line: 93, column: 5, scope: !280)
!292 = !DILocation(line: 94, column: 26, scope: !280)
!293 = !DILocation(line: 94, column: 32, scope: !280)
!294 = !DILocation(line: 94, column: 5, scope: !280)
!295 = !DILocation(line: 96, column: 43, scope: !280)
!296 = !DILocation(line: 96, column: 46, scope: !280)
!297 = !DILocation(line: 96, column: 52, scope: !280)
!298 = !DILocation(line: 96, column: 26, scope: !280)
!299 = !DILocation(line: 96, column: 10, scope: !280)
!300 = !DILocation(line: 97, column: 9, scope: !301)
!301 = distinct !DILexicalBlock(scope: !280, file: !13, line: 97, column: 9)
!302 = !DILocation(line: 97, column: 9, scope: !280)
!303 = !DILocation(line: 98, column: 31, scope: !304)
!304 = distinct !DILexicalBlock(scope: !301, file: !13, line: 97, column: 15)
!305 = !DILocation(line: 98, column: 37, scope: !304)
!306 = !DILocation(line: 98, column: 43, scope: !304)
!307 = !DILocation(line: 98, column: 9, scope: !304)
!308 = !DILocation(line: 99, column: 33, scope: !304)
!309 = !DILocation(line: 99, column: 39, scope: !304)
!310 = !DILocation(line: 99, column: 9, scope: !304)
!311 = !DILocation(line: 100, column: 5, scope: !304)
!312 = !DILocation(line: 101, column: 1, scope: !280)
!313 = distinct !DISubprogram(name: "release", scope: !56, file: !56, line: 30, type: !218, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !102)
!314 = !DILocalVariable(name: "tid", arg: 1, scope: !313, file: !56, line: 30, type: !27)
!315 = !DILocation(line: 30, column: 19, scope: !313)
!316 = !DILocation(line: 32, column: 35, scope: !313)
!317 = !DILocation(line: 32, column: 29, scope: !313)
!318 = !DILocation(line: 32, column: 5, scope: !313)
!319 = !DILocation(line: 33, column: 1, scope: !313)
!320 = distinct !DISubprogram(name: "mcslock_release", scope: !13, file: !13, line: 110, type: !281, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!321 = !DILocalVariable(name: "l", arg: 1, scope: !320, file: !13, line: 110, type: !245)
!322 = !DILocation(line: 110, column: 28, scope: !320)
!323 = !DILocalVariable(name: "node", arg: 2, scope: !320, file: !13, line: 110, type: !11)
!324 = !DILocation(line: 110, column: 43, scope: !320)
!325 = !DILocalVariable(name: "next", scope: !320, file: !13, line: 112, type: !11)
!326 = !DILocation(line: 112, column: 17, scope: !320)
!327 = !DILocation(line: 114, column: 30, scope: !328)
!328 = distinct !DILexicalBlock(scope: !320, file: !13, line: 114, column: 9)
!329 = !DILocation(line: 114, column: 36, scope: !328)
!330 = !DILocation(line: 114, column: 9, scope: !328)
!331 = !DILocation(line: 114, column: 42, scope: !328)
!332 = !DILocation(line: 114, column: 9, scope: !320)
!333 = !DILocation(line: 115, column: 54, scope: !334)
!334 = distinct !DILexicalBlock(scope: !328, file: !13, line: 114, column: 51)
!335 = !DILocation(line: 115, column: 57, scope: !334)
!336 = !DILocation(line: 115, column: 63, scope: !334)
!337 = !DILocation(line: 115, column: 30, scope: !334)
!338 = !DILocation(line: 115, column: 14, scope: !334)
!339 = !DILocation(line: 116, column: 13, scope: !340)
!340 = distinct !DILexicalBlock(scope: !334, file: !13, line: 116, column: 13)
!341 = !DILocation(line: 116, column: 21, scope: !340)
!342 = !DILocation(line: 116, column: 18, scope: !340)
!343 = !DILocation(line: 116, column: 13, scope: !334)
!344 = !DILocation(line: 117, column: 13, scope: !345)
!345 = distinct !DILexicalBlock(scope: !340, file: !13, line: 116, column: 27)
!346 = !DILocation(line: 119, column: 35, scope: !334)
!347 = !DILocation(line: 119, column: 41, scope: !334)
!348 = !DILocation(line: 119, column: 9, scope: !334)
!349 = !DILocation(line: 120, column: 5, scope: !334)
!350 = !DILocation(line: 121, column: 47, scope: !320)
!351 = !DILocation(line: 121, column: 53, scope: !320)
!352 = !DILocation(line: 121, column: 26, scope: !320)
!353 = !DILocation(line: 121, column: 10, scope: !320)
!354 = !DILocation(line: 122, column: 26, scope: !320)
!355 = !DILocation(line: 122, column: 32, scope: !320)
!356 = !DILocation(line: 122, column: 5, scope: !320)
!357 = !DILocation(line: 123, column: 1, scope: !320)
!358 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !359, file: !359, line: 322, type: !360, scopeLine: 323, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!359 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!360 = !DISubroutineType(types: !361)
!361 = !{null, !362, !5}
!362 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!363 = !DILocalVariable(name: "a", arg: 1, scope: !358, file: !359, line: 322, type: !362)
!364 = !DILocation(line: 322, column: 36, scope: !358)
!365 = !DILocalVariable(name: "v", arg: 2, scope: !358, file: !359, line: 322, type: !5)
!366 = !DILocation(line: 322, column: 45, scope: !358)
!367 = !DILocation(line: 329, column: 19, scope: !358)
!368 = !DILocation(line: 329, column: 31, scope: !358)
!369 = !DILocation(line: 329, column: 34, scope: !358)
!370 = !DILocation(line: 324, column: 5, scope: !358)
!371 = !{i64 400436, i64 400451, i64 400478}
!372 = !DILocation(line: 331, column: 1, scope: !358)
!373 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !359, file: !359, line: 271, type: !374, scopeLine: 272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!374 = !DISubroutineType(types: !375)
!375 = !{null, !376, !27}
!376 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!377 = !DILocalVariable(name: "a", arg: 1, scope: !373, file: !359, line: 271, type: !376)
!378 = !DILocation(line: 271, column: 34, scope: !373)
!379 = !DILocalVariable(name: "v", arg: 2, scope: !373, file: !359, line: 271, type: !27)
!380 = !DILocation(line: 271, column: 47, scope: !373)
!381 = !DILocation(line: 278, column: 19, scope: !373)
!382 = !DILocation(line: 278, column: 31, scope: !373)
!383 = !DILocation(line: 278, column: 34, scope: !373)
!384 = !DILocation(line: 273, column: 5, scope: !373)
!385 = !{i64 399024, i64 399039, i64 399066}
!386 = !DILocation(line: 280, column: 1, scope: !373)
!387 = distinct !DISubprogram(name: "vatomicptr_cmpxchg", scope: !359, file: !359, line: 804, type: !388, scopeLine: 805, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!388 = !DISubroutineType(types: !389)
!389 = !{!5, !362, !5, !5}
!390 = !DILocalVariable(name: "a", arg: 1, scope: !387, file: !359, line: 804, type: !362)
!391 = !DILocation(line: 804, column: 34, scope: !387)
!392 = !DILocalVariable(name: "e", arg: 2, scope: !387, file: !359, line: 804, type: !5)
!393 = !DILocation(line: 804, column: 43, scope: !387)
!394 = !DILocalVariable(name: "v", arg: 3, scope: !387, file: !359, line: 804, type: !5)
!395 = !DILocation(line: 804, column: 52, scope: !387)
!396 = !DILocalVariable(name: "old", scope: !387, file: !359, line: 806, type: !5)
!397 = !DILocation(line: 806, column: 11, scope: !387)
!398 = !DILocalVariable(name: "tmp", scope: !387, file: !359, line: 807, type: !27)
!399 = !DILocation(line: 807, column: 15, scope: !387)
!400 = !DILocation(line: 820, column: 22, scope: !387)
!401 = !DILocation(line: 820, column: 37, scope: !387)
!402 = !DILocation(line: 820, column: 49, scope: !387)
!403 = !DILocation(line: 820, column: 52, scope: !387)
!404 = !DILocation(line: 808, column: 5, scope: !387)
!405 = !{i64 414324, i64 414346, i64 414361, i64 414393, i64 414426, i64 414445, i64 414485, i64 414513, i64 414532, i64 414547}
!406 = !DILocation(line: 822, column: 12, scope: !387)
!407 = !DILocation(line: 822, column: 5, scope: !387)
!408 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !359, file: !359, line: 504, type: !409, scopeLine: 505, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!409 = !DISubroutineType(types: !410)
!410 = !{!5, !362, !5}
!411 = !DILocalVariable(name: "a", arg: 1, scope: !408, file: !359, line: 504, type: !362)
!412 = !DILocation(line: 504, column: 31, scope: !408)
!413 = !DILocalVariable(name: "v", arg: 2, scope: !408, file: !359, line: 504, type: !5)
!414 = !DILocation(line: 504, column: 40, scope: !408)
!415 = !DILocalVariable(name: "old", scope: !408, file: !359, line: 506, type: !5)
!416 = !DILocation(line: 506, column: 11, scope: !408)
!417 = !DILocalVariable(name: "tmp", scope: !408, file: !359, line: 507, type: !27)
!418 = !DILocation(line: 507, column: 15, scope: !408)
!419 = !DILocation(line: 517, column: 22, scope: !408)
!420 = !DILocation(line: 517, column: 34, scope: !408)
!421 = !DILocation(line: 517, column: 37, scope: !408)
!422 = !DILocation(line: 508, column: 5, scope: !408)
!423 = !{i64 405675, i64 405697, i64 405712, i64 405744, i64 405784, i64 405812, i64 405831}
!424 = !DILocation(line: 519, column: 12, scope: !408)
!425 = !DILocation(line: 519, column: 5, scope: !408)
!426 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !359, file: !359, line: 305, type: !360, scopeLine: 306, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!427 = !DILocalVariable(name: "a", arg: 1, scope: !426, file: !359, line: 305, type: !362)
!428 = !DILocation(line: 305, column: 36, scope: !426)
!429 = !DILocalVariable(name: "v", arg: 2, scope: !426, file: !359, line: 305, type: !5)
!430 = !DILocation(line: 305, column: 45, scope: !426)
!431 = !DILocation(line: 312, column: 19, scope: !426)
!432 = !DILocation(line: 312, column: 31, scope: !426)
!433 = !DILocation(line: 312, column: 34, scope: !426)
!434 = !DILocation(line: 307, column: 5, scope: !426)
!435 = !{i64 399960, i64 399982, i64 400009}
!436 = !DILocation(line: 314, column: 1, scope: !426)
!437 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !438, file: !438, line: 4390, type: !439, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!438 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!439 = !DISubroutineType(types: !440)
!440 = !{!27, !441, !27}
!441 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !442, size: 32)
!442 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!443 = !DILocalVariable(name: "a", arg: 1, scope: !437, file: !438, line: 4390, type: !441)
!444 = !DILocation(line: 4390, column: 43, scope: !437)
!445 = !DILocalVariable(name: "c", arg: 2, scope: !437, file: !438, line: 4390, type: !27)
!446 = !DILocation(line: 4390, column: 56, scope: !437)
!447 = !DILocalVariable(name: "ret", scope: !437, file: !438, line: 4392, type: !27)
!448 = !DILocation(line: 4392, column: 15, scope: !437)
!449 = !DILocation(line: 4392, column: 21, scope: !437)
!450 = !DILocalVariable(name: "o", scope: !437, file: !438, line: 4393, type: !27)
!451 = !DILocation(line: 4393, column: 15, scope: !437)
!452 = !DILocation(line: 4394, column: 5, scope: !437)
!453 = !DILocation(line: 4395, column: 9, scope: !454)
!454 = distinct !DILexicalBlock(scope: !437, file: !438, line: 4394, column: 52)
!455 = !{i64 2148172662}
!456 = !DILocation(line: 4396, column: 15, scope: !454)
!457 = !DILocation(line: 4396, column: 13, scope: !454)
!458 = distinct !{!458, !452, !459, !129}
!459 = !DILocation(line: 4397, column: 5, scope: !437)
!460 = !DILocation(line: 4398, column: 12, scope: !437)
!461 = !DILocation(line: 4398, column: 5, scope: !437)
!462 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !359, file: !359, line: 93, type: !463, scopeLine: 94, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!463 = !DISubroutineType(types: !464)
!464 = !{!27, !441}
!465 = !DILocalVariable(name: "a", arg: 1, scope: !462, file: !359, line: 93, type: !441)
!466 = !DILocation(line: 93, column: 39, scope: !462)
!467 = !DILocalVariable(name: "val", scope: !462, file: !359, line: 95, type: !27)
!468 = !DILocation(line: 95, column: 15, scope: !462)
!469 = !DILocation(line: 100, column: 19, scope: !462)
!470 = !DILocation(line: 100, column: 22, scope: !462)
!471 = !DILocation(line: 96, column: 5, scope: !462)
!472 = !{i64 394202, i64 394231}
!473 = !DILocation(line: 102, column: 12, scope: !462)
!474 = !DILocation(line: 102, column: 5, scope: !462)
!475 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !359, file: !359, line: 219, type: !476, scopeLine: 220, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!476 = !DISubroutineType(types: !477)
!477 = !{!5, !478}
!478 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !479, size: 32)
!479 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!480 = !DILocalVariable(name: "a", arg: 1, scope: !475, file: !359, line: 219, type: !478)
!481 = !DILocation(line: 219, column: 41, scope: !475)
!482 = !DILocalVariable(name: "val", scope: !475, file: !359, line: 221, type: !5)
!483 = !DILocation(line: 221, column: 11, scope: !475)
!484 = !DILocation(line: 226, column: 19, scope: !475)
!485 = !DILocation(line: 226, column: 22, scope: !475)
!486 = !DILocation(line: 222, column: 5, scope: !475)
!487 = !{i64 397610, i64 397639}
!488 = !DILocation(line: 228, column: 12, scope: !475)
!489 = !DILocation(line: 228, column: 5, scope: !475)
!490 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !359, file: !359, line: 858, type: !388, scopeLine: 859, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!491 = !DILocalVariable(name: "a", arg: 1, scope: !490, file: !359, line: 858, type: !362)
!492 = !DILocation(line: 858, column: 38, scope: !490)
!493 = !DILocalVariable(name: "e", arg: 2, scope: !490, file: !359, line: 858, type: !5)
!494 = !DILocation(line: 858, column: 47, scope: !490)
!495 = !DILocalVariable(name: "v", arg: 3, scope: !490, file: !359, line: 858, type: !5)
!496 = !DILocation(line: 858, column: 56, scope: !490)
!497 = !DILocalVariable(name: "old", scope: !490, file: !359, line: 860, type: !5)
!498 = !DILocation(line: 860, column: 11, scope: !490)
!499 = !DILocalVariable(name: "tmp", scope: !490, file: !359, line: 861, type: !27)
!500 = !DILocation(line: 861, column: 15, scope: !490)
!501 = !DILocation(line: 874, column: 22, scope: !490)
!502 = !DILocation(line: 874, column: 37, scope: !490)
!503 = !DILocation(line: 874, column: 49, scope: !490)
!504 = !DILocation(line: 874, column: 52, scope: !490)
!505 = !DILocation(line: 862, column: 5, scope: !490)
!506 = !{i64 415889, i64 415911, i64 415926, i64 415958, i64 415991, i64 416010, i64 416050, i64 416078, i64 416097, i64 416112}
!507 = !DILocation(line: 876, column: 12, scope: !490)
!508 = !DILocation(line: 876, column: 5, scope: !490)
!509 = distinct !DISubprogram(name: "vatomicptr_await_neq_rlx", scope: !438, file: !438, line: 4358, type: !510, scopeLine: 4359, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!510 = !DISubroutineType(types: !511)
!511 = !{!5, !478, !5}
!512 = !DILocalVariable(name: "a", arg: 1, scope: !509, file: !438, line: 4358, type: !478)
!513 = !DILocation(line: 4358, column: 46, scope: !509)
!514 = !DILocalVariable(name: "c", arg: 2, scope: !509, file: !438, line: 4358, type: !5)
!515 = !DILocation(line: 4358, column: 55, scope: !509)
!516 = !DILocalVariable(name: "cur", scope: !509, file: !438, line: 4360, type: !5)
!517 = !DILocation(line: 4360, column: 11, scope: !509)
!518 = !DILocation(line: 4361, column: 5, scope: !509)
!519 = !DILocation(line: 4362, column: 9, scope: !520)
!520 = distinct !DILexicalBlock(scope: !509, file: !438, line: 4361, column: 60)
!521 = !{i64 2148172496}
!522 = distinct !{!522, !518, !523, !129}
!523 = !DILocation(line: 4363, column: 5, scope: !509)
!524 = !DILocation(line: 4364, column: 12, scope: !509)
!525 = !DILocation(line: 4364, column: 5, scope: !509)
!526 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !359, file: !359, line: 201, type: !476, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!527 = !DILocalVariable(name: "a", arg: 1, scope: !526, file: !359, line: 201, type: !478)
!528 = !DILocation(line: 201, column: 41, scope: !526)
!529 = !DILocalVariable(name: "val", scope: !526, file: !359, line: 203, type: !5)
!530 = !DILocation(line: 203, column: 11, scope: !526)
!531 = !DILocation(line: 208, column: 19, scope: !526)
!532 = !DILocation(line: 208, column: 22, scope: !526)
!533 = !DILocation(line: 204, column: 5, scope: !526)
!534 = !{i64 397119, i64 397148}
!535 = !DILocation(line: 210, column: 12, scope: !526)
!536 = !DILocation(line: 210, column: 5, scope: !526)
!537 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !359, file: !359, line: 254, type: !374, scopeLine: 255, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!538 = !DILocalVariable(name: "a", arg: 1, scope: !537, file: !359, line: 254, type: !376)
!539 = !DILocation(line: 254, column: 34, scope: !537)
!540 = !DILocalVariable(name: "v", arg: 2, scope: !537, file: !359, line: 254, type: !27)
!541 = !DILocation(line: 254, column: 47, scope: !537)
!542 = !DILocation(line: 261, column: 19, scope: !537)
!543 = !DILocation(line: 261, column: 31, scope: !537)
!544 = !DILocation(line: 261, column: 34, scope: !537)
!545 = !DILocation(line: 256, column: 5, scope: !537)
!546 = !{i64 398549, i64 398571, i64 398598}
!547 = !DILocation(line: 263, column: 1, scope: !537)
