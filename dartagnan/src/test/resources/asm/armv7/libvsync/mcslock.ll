; ModuleID = '/opt/libvsync/test/spinlock/mcslock.c'
source_filename = "/opt/libvsync/test/spinlock/mcslock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.mcslock_s = type { %struct.vatomicptr_s }
%struct.vatomicptr_s = type { ptr }
%struct.mcs_node_s = type { %struct.vatomicptr_s, %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !66
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !33
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !40
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !45
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 1 + 0)\00", align 1, !dbg !49
@lock = dso_local global %struct.mcslock_s zeroinitializer, align 4, !dbg !54
@nodes = dso_local global [3 x %struct.mcs_node_s] zeroinitializer, align 4, !dbg !61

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
  %4 = load i8, ptr %2, align 1, !dbg !272
  %5 = trunc i8 %4 to i1, !dbg !272
  %6 = zext i1 %5 to i32, !dbg !272
  call void @__VERIFIER_assume(i32 noundef %6), !dbg !273
  ret void, !dbg !274
}

; Function Attrs: noinline nounwind optnone
define internal void @mcslock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !275 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !278, !DIExpression(), !279)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !280, !DIExpression(), !281)
    #dbg_declare(ptr %5, !282, !DIExpression(), !283)
  %6 = load ptr, ptr %4, align 4, !dbg !284
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !285
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !286
  %8 = load ptr, ptr %4, align 4, !dbg !287
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !288
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !289
  %10 = load ptr, ptr %3, align 4, !dbg !290
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !291
  %12 = load ptr, ptr %4, align 4, !dbg !292
  %13 = call ptr @vatomicptr_xchg(ptr noundef %11, ptr noundef %12), !dbg !293
  store ptr %13, ptr %5, align 4, !dbg !294
  %14 = load ptr, ptr %5, align 4, !dbg !295
  %15 = icmp ne ptr %14, null, !dbg !295
  br i1 %15, label %16, label %23, !dbg !297

16:                                               ; preds = %2
  %17 = load ptr, ptr %5, align 4, !dbg !298
  %18 = getelementptr inbounds %struct.mcs_node_s, ptr %17, i32 0, i32 0, !dbg !300
  %19 = load ptr, ptr %4, align 4, !dbg !301
  call void @vatomicptr_write_rel(ptr noundef %18, ptr noundef %19), !dbg !302
  %20 = load ptr, ptr %4, align 4, !dbg !303
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 1, !dbg !304
  %22 = call i32 @vatomic32_await_eq_acq(ptr noundef %21, i32 noundef 0), !dbg !305
  br label %23, !dbg !306

23:                                               ; preds = %16, %2
  ret void, !dbg !307
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !308 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !309, !DIExpression(), !310)
  %3 = load i32, ptr %2, align 4, !dbg !311
  %4 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i32 0, i32 %3, !dbg !312
  call void @mcslock_release(ptr noundef @lock, ptr noundef %4), !dbg !313
  ret void, !dbg !314
}

; Function Attrs: noinline nounwind optnone
define internal void @mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !315 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !316, !DIExpression(), !317)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !318, !DIExpression(), !319)
    #dbg_declare(ptr %5, !320, !DIExpression(), !321)
  %6 = load ptr, ptr %4, align 4, !dbg !322
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !324
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !325
  %9 = icmp eq ptr %8, null, !dbg !326
  br i1 %9, label %10, label %23, !dbg !327

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 4, !dbg !328
  %12 = getelementptr inbounds %struct.mcslock_s, ptr %11, i32 0, i32 0, !dbg !330
  %13 = load ptr, ptr %4, align 4, !dbg !331
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !332
  store ptr %14, ptr %5, align 4, !dbg !333
  %15 = load ptr, ptr %5, align 4, !dbg !334
  %16 = load ptr, ptr %4, align 4, !dbg !336
  %17 = icmp eq ptr %15, %16, !dbg !337
  br i1 %17, label %18, label %19, !dbg !338

18:                                               ; preds = %10
  br label %29, !dbg !339

19:                                               ; preds = %10
  %20 = load ptr, ptr %4, align 4, !dbg !341
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 0, !dbg !342
  %22 = call ptr @vatomicptr_await_neq_rlx(ptr noundef %21, ptr noundef null), !dbg !343
  br label %23, !dbg !344

23:                                               ; preds = %19, %2
  %24 = load ptr, ptr %4, align 4, !dbg !345
  %25 = getelementptr inbounds %struct.mcs_node_s, ptr %24, i32 0, i32 0, !dbg !346
  %26 = call ptr @vatomicptr_read_acq(ptr noundef %25), !dbg !347
  store ptr %26, ptr %5, align 4, !dbg !348
  %27 = load ptr, ptr %5, align 4, !dbg !349
  %28 = getelementptr inbounds %struct.mcs_node_s, ptr %27, i32 0, i32 1, !dbg !350
  call void @vatomic32_write_rel(ptr noundef %28, i32 noundef 0), !dbg !351
  br label %29, !dbg !352

29:                                               ; preds = %23, %18
  ret void, !dbg !352
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !353 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !358, !DIExpression(), !359)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !360, !DIExpression(), !361)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !362, !srcloc !363
  %6 = load ptr, ptr %3, align 4, !dbg !364
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !365
  %8 = load ptr, ptr %4, align 4, !dbg !366
  store ptr %8, ptr %5, align 4, !dbg !367
  %9 = load i32, ptr %5, align 4, !dbg !367
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !367
  call void asm sideeffect "", "~{memory}"() #5, !dbg !368, !srcloc !369
  ret void, !dbg !370
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !371 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !375, !DIExpression(), !376)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !377, !DIExpression(), !378)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !379, !srcloc !380
  %6 = load ptr, ptr %3, align 4, !dbg !381
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !382
  %8 = load i32, ptr %4, align 4, !dbg !383
  store i32 %8, ptr %5, align 4, !dbg !384
  %9 = load i32, ptr %5, align 4, !dbg !384
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !384
  call void asm sideeffect "", "~{memory}"() #5, !dbg !385, !srcloc !386
  ret void, !dbg !387
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !388 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !391, !DIExpression(), !392)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !393, !DIExpression(), !394)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !395, !DIExpression(), !396)
    #dbg_declare(ptr %7, !397, !DIExpression(), !398)
  %10 = load ptr, ptr %5, align 4, !dbg !399
  store ptr %10, ptr %7, align 4, !dbg !398
  call void asm sideeffect "", "~{memory}"() #5, !dbg !400, !srcloc !401
  %11 = load ptr, ptr %4, align 4, !dbg !402
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !403
  %13 = load ptr, ptr %6, align 4, !dbg !404
  store ptr %13, ptr %8, align 4, !dbg !405
  %14 = load i32, ptr %7, align 4, !dbg !405
  %15 = load i32, ptr %8, align 4, !dbg !405
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 seq_cst seq_cst, align 4, !dbg !405
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !405
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !405
  br i1 %18, label %20, label %19, !dbg !405

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !405
  br label %20, !dbg !405

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !405
  store i8 %21, ptr %9, align 1, !dbg !405
  %22 = load i8, ptr %9, align 1, !dbg !405
  %23 = trunc i8 %22 to i1, !dbg !405
  call void asm sideeffect "", "~{memory}"() #5, !dbg !406, !srcloc !407
  %24 = load ptr, ptr %7, align 4, !dbg !408
  ret ptr %24, !dbg !409
}

declare void @__VERIFIER_assume(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !410 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !413, !DIExpression(), !414)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !415, !DIExpression(), !416)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !417, !srcloc !418
    #dbg_declare(ptr %5, !419, !DIExpression(), !420)
  %8 = load ptr, ptr %3, align 4, !dbg !421
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !422
  %10 = load ptr, ptr %4, align 4, !dbg !423
  store ptr %10, ptr %6, align 4, !dbg !424
  %11 = load i32, ptr %6, align 4, !dbg !424
  %12 = atomicrmw xchg ptr %9, i32 %11 seq_cst, align 4, !dbg !424
  store i32 %12, ptr %7, align 4, !dbg !424
  %13 = load ptr, ptr %7, align 4, !dbg !424
  store ptr %13, ptr %5, align 4, !dbg !420
  call void asm sideeffect "", "~{memory}"() #5, !dbg !425, !srcloc !426
  %14 = load ptr, ptr %5, align 4, !dbg !427
  ret ptr %14, !dbg !428
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !429 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !430, !DIExpression(), !431)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !432, !DIExpression(), !433)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !434, !srcloc !435
  %6 = load ptr, ptr %3, align 4, !dbg !436
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !437
  %8 = load ptr, ptr %4, align 4, !dbg !438
  store ptr %8, ptr %5, align 4, !dbg !439
  %9 = load i32, ptr %5, align 4, !dbg !439
  store atomic i32 %9, ptr %7 release, align 4, !dbg !439
  call void asm sideeffect "", "~{memory}"() #5, !dbg !440, !srcloc !441
  ret void, !dbg !442
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !443 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !449, !DIExpression(), !450)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !451, !DIExpression(), !452)
    #dbg_declare(ptr %5, !453, !DIExpression(), !454)
  %8 = load i32, ptr %4, align 4, !dbg !455
  store i32 %8, ptr %5, align 4, !dbg !454
    #dbg_declare(ptr %6, !456, !DIExpression(), !457)
  store i32 0, ptr %6, align 4, !dbg !457
    #dbg_declare(ptr %7, !458, !DIExpression(), !460)
  store i32 0, ptr %7, align 4, !dbg !460
  br label %9, !dbg !460

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 4, !dbg !461
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !461
  store i32 %11, ptr %6, align 4, !dbg !461
  %12 = load i32, ptr %4, align 4, !dbg !461
  %13 = icmp ne i32 %11, %12, !dbg !461
  %14 = zext i1 %13 to i32, !dbg !461
  store i32 %14, ptr %7, align 4, !dbg !461
  %15 = load i32, ptr %7, align 4, !dbg !461
  %16 = icmp ne i32 %15, 0, !dbg !460
  br i1 %16, label %17, label %21, !dbg !460

17:                                               ; preds = %9
  br label %18, !dbg !463

18:                                               ; preds = %17
  br label %19, !dbg !465

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !467
  store i32 %20, ptr %5, align 4, !dbg !468
  br label %9, !dbg !461, !llvm.loop !469

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !471
  ret i32 %22, !dbg !472
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !473 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !476, !DIExpression(), !477)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !478, !srcloc !479
    #dbg_declare(ptr %3, !480, !DIExpression(), !481)
  %5 = load ptr, ptr %2, align 4, !dbg !482
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !483
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !484
  store i32 %7, ptr %4, align 4, !dbg !484
  %8 = load i32, ptr %4, align 4, !dbg !484
  store i32 %8, ptr %3, align 4, !dbg !481
  call void asm sideeffect "", "~{memory}"() #5, !dbg !485, !srcloc !486
  %9 = load i32, ptr %3, align 4, !dbg !487
  ret i32 %9, !dbg !488
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !489 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !494, !DIExpression(), !495)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !496, !srcloc !497
    #dbg_declare(ptr %3, !498, !DIExpression(), !499)
  %5 = load ptr, ptr %2, align 4, !dbg !500
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !501
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !502
  store i32 %7, ptr %4, align 4, !dbg !502
  %8 = load ptr, ptr %4, align 4, !dbg !502
  store ptr %8, ptr %3, align 4, !dbg !499
  call void asm sideeffect "", "~{memory}"() #5, !dbg !503, !srcloc !504
  %9 = load ptr, ptr %3, align 4, !dbg !505
  ret ptr %9, !dbg !506
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !507 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !508, !DIExpression(), !509)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !510, !DIExpression(), !511)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !512, !DIExpression(), !513)
    #dbg_declare(ptr %7, !514, !DIExpression(), !515)
  %10 = load ptr, ptr %5, align 4, !dbg !516
  store ptr %10, ptr %7, align 4, !dbg !515
  call void asm sideeffect "", "~{memory}"() #5, !dbg !517, !srcloc !518
  %11 = load ptr, ptr %4, align 4, !dbg !519
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !520
  %13 = load ptr, ptr %6, align 4, !dbg !521
  store ptr %13, ptr %8, align 4, !dbg !522
  %14 = load i32, ptr %7, align 4, !dbg !522
  %15 = load i32, ptr %8, align 4, !dbg !522
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !522
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !522
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !522
  br i1 %18, label %20, label %19, !dbg !522

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !522
  br label %20, !dbg !522

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !522
  store i8 %21, ptr %9, align 1, !dbg !522
  %22 = load i8, ptr %9, align 1, !dbg !522
  %23 = trunc i8 %22 to i1, !dbg !522
  call void asm sideeffect "", "~{memory}"() #5, !dbg !523, !srcloc !524
  %24 = load ptr, ptr %7, align 4, !dbg !525
  ret ptr %24, !dbg !526
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_neq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !527 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !530, !DIExpression(), !531)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !532, !DIExpression(), !533)
    #dbg_declare(ptr %5, !534, !DIExpression(), !535)
  store ptr null, ptr %5, align 4, !dbg !535
    #dbg_declare(ptr %6, !536, !DIExpression(), !538)
  store i32 0, ptr %6, align 4, !dbg !538
  br label %7, !dbg !538

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 4, !dbg !539
  %9 = call ptr @vatomicptr_read_rlx(ptr noundef %8), !dbg !539
  store ptr %9, ptr %5, align 4, !dbg !539
  %10 = load ptr, ptr %5, align 4, !dbg !539
  %11 = load ptr, ptr %4, align 4, !dbg !539
  %12 = icmp eq ptr %10, %11, !dbg !539
  %13 = zext i1 %12 to i32, !dbg !539
  store i32 %13, ptr %6, align 4, !dbg !539
  %14 = load i32, ptr %6, align 4, !dbg !539
  %15 = icmp ne i32 %14, 0, !dbg !538
  br i1 %15, label %16, label %19, !dbg !538

16:                                               ; preds = %7
  br label %17, !dbg !541

17:                                               ; preds = %16
  br label %18, !dbg !543

18:                                               ; preds = %17
  br label %7, !dbg !539, !llvm.loop !545

19:                                               ; preds = %7
  %20 = load ptr, ptr %5, align 4, !dbg !547
  ret ptr %20, !dbg !548
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !549 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !550, !DIExpression(), !551)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !552, !srcloc !553
    #dbg_declare(ptr %3, !554, !DIExpression(), !555)
  %5 = load ptr, ptr %2, align 4, !dbg !556
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !557
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !558
  store i32 %7, ptr %4, align 4, !dbg !558
  %8 = load ptr, ptr %4, align 4, !dbg !558
  store ptr %8, ptr %3, align 4, !dbg !555
  call void asm sideeffect "", "~{memory}"() #5, !dbg !559, !srcloc !560
  %9 = load ptr, ptr %3, align 4, !dbg !561
  ret ptr %9, !dbg !562
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !563 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !564, !DIExpression(), !565)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !566, !DIExpression(), !567)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !568, !srcloc !569
  %6 = load ptr, ptr %3, align 4, !dbg !570
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !571
  %8 = load i32, ptr %4, align 4, !dbg !572
  store i32 %8, ptr %5, align 4, !dbg !573
  %9 = load i32, ptr %5, align 4, !dbg !573
  store atomic i32 %9, ptr %7 release, align 4, !dbg !573
  call void asm sideeffect "", "~{memory}"() #5, !dbg !574, !srcloc !575
  ret void, !dbg !576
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
!4 = !{!5, !6, !11, !27}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcs_node_t", file: !13, line: 35, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/mcslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9d99c35ff9bf408394d7b0e7228e6dd0")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcs_node_s", file: !13, line: 32, size: 64, elements: !15)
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
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcslock_s", file: !13, line: 38, size: 32, elements: !59)
!59 = !{!60}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !58, file: !13, line: 39, baseType: !17, size: 32, align: 32)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !56, line: 12, type: !63, isLocal: false, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 192, elements: !64)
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
!266 = distinct !DISubprogram(name: "verification_assume", scope: !267, file: !267, line: 113, type: !268, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!267 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8acc7bed9ebbe74ee03a85269867f499")
!268 = !DISubroutineType(types: !269)
!269 = !{null, !228}
!270 = !DILocalVariable(name: "cond", arg: 1, scope: !266, file: !267, line: 113, type: !228)
!271 = !DILocation(line: 113, column: 29, scope: !266)
!272 = !DILocation(line: 115, column: 23, scope: !266)
!273 = !DILocation(line: 115, column: 5, scope: !266)
!274 = !DILocation(line: 116, column: 1, scope: !266)
!275 = distinct !DISubprogram(name: "mcslock_acquire", scope: !13, file: !13, line: 89, type: !276, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!276 = !DISubroutineType(types: !277)
!277 = !{null, !245, !11}
!278 = !DILocalVariable(name: "l", arg: 1, scope: !275, file: !13, line: 89, type: !245)
!279 = !DILocation(line: 89, column: 28, scope: !275)
!280 = !DILocalVariable(name: "node", arg: 2, scope: !275, file: !13, line: 89, type: !11)
!281 = !DILocation(line: 89, column: 43, scope: !275)
!282 = !DILocalVariable(name: "pred", scope: !275, file: !13, line: 91, type: !11)
!283 = !DILocation(line: 91, column: 17, scope: !275)
!284 = !DILocation(line: 93, column: 27, scope: !275)
!285 = !DILocation(line: 93, column: 33, scope: !275)
!286 = !DILocation(line: 93, column: 5, scope: !275)
!287 = !DILocation(line: 94, column: 26, scope: !275)
!288 = !DILocation(line: 94, column: 32, scope: !275)
!289 = !DILocation(line: 94, column: 5, scope: !275)
!290 = !DILocation(line: 96, column: 43, scope: !275)
!291 = !DILocation(line: 96, column: 46, scope: !275)
!292 = !DILocation(line: 96, column: 52, scope: !275)
!293 = !DILocation(line: 96, column: 26, scope: !275)
!294 = !DILocation(line: 96, column: 10, scope: !275)
!295 = !DILocation(line: 97, column: 9, scope: !296)
!296 = distinct !DILexicalBlock(scope: !275, file: !13, line: 97, column: 9)
!297 = !DILocation(line: 97, column: 9, scope: !275)
!298 = !DILocation(line: 98, column: 31, scope: !299)
!299 = distinct !DILexicalBlock(scope: !296, file: !13, line: 97, column: 15)
!300 = !DILocation(line: 98, column: 37, scope: !299)
!301 = !DILocation(line: 98, column: 43, scope: !299)
!302 = !DILocation(line: 98, column: 9, scope: !299)
!303 = !DILocation(line: 99, column: 33, scope: !299)
!304 = !DILocation(line: 99, column: 39, scope: !299)
!305 = !DILocation(line: 99, column: 9, scope: !299)
!306 = !DILocation(line: 100, column: 5, scope: !299)
!307 = !DILocation(line: 101, column: 1, scope: !275)
!308 = distinct !DISubprogram(name: "release", scope: !56, file: !56, line: 30, type: !218, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !102)
!309 = !DILocalVariable(name: "tid", arg: 1, scope: !308, file: !56, line: 30, type: !27)
!310 = !DILocation(line: 30, column: 19, scope: !308)
!311 = !DILocation(line: 32, column: 35, scope: !308)
!312 = !DILocation(line: 32, column: 29, scope: !308)
!313 = !DILocation(line: 32, column: 5, scope: !308)
!314 = !DILocation(line: 33, column: 1, scope: !308)
!315 = distinct !DISubprogram(name: "mcslock_release", scope: !13, file: !13, line: 110, type: !276, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!316 = !DILocalVariable(name: "l", arg: 1, scope: !315, file: !13, line: 110, type: !245)
!317 = !DILocation(line: 110, column: 28, scope: !315)
!318 = !DILocalVariable(name: "node", arg: 2, scope: !315, file: !13, line: 110, type: !11)
!319 = !DILocation(line: 110, column: 43, scope: !315)
!320 = !DILocalVariable(name: "next", scope: !315, file: !13, line: 112, type: !11)
!321 = !DILocation(line: 112, column: 17, scope: !315)
!322 = !DILocation(line: 114, column: 30, scope: !323)
!323 = distinct !DILexicalBlock(scope: !315, file: !13, line: 114, column: 9)
!324 = !DILocation(line: 114, column: 36, scope: !323)
!325 = !DILocation(line: 114, column: 9, scope: !323)
!326 = !DILocation(line: 114, column: 42, scope: !323)
!327 = !DILocation(line: 114, column: 9, scope: !315)
!328 = !DILocation(line: 115, column: 54, scope: !329)
!329 = distinct !DILexicalBlock(scope: !323, file: !13, line: 114, column: 51)
!330 = !DILocation(line: 115, column: 57, scope: !329)
!331 = !DILocation(line: 115, column: 63, scope: !329)
!332 = !DILocation(line: 115, column: 30, scope: !329)
!333 = !DILocation(line: 115, column: 14, scope: !329)
!334 = !DILocation(line: 116, column: 13, scope: !335)
!335 = distinct !DILexicalBlock(scope: !329, file: !13, line: 116, column: 13)
!336 = !DILocation(line: 116, column: 21, scope: !335)
!337 = !DILocation(line: 116, column: 18, scope: !335)
!338 = !DILocation(line: 116, column: 13, scope: !329)
!339 = !DILocation(line: 117, column: 13, scope: !340)
!340 = distinct !DILexicalBlock(scope: !335, file: !13, line: 116, column: 27)
!341 = !DILocation(line: 119, column: 35, scope: !329)
!342 = !DILocation(line: 119, column: 41, scope: !329)
!343 = !DILocation(line: 119, column: 9, scope: !329)
!344 = !DILocation(line: 120, column: 5, scope: !329)
!345 = !DILocation(line: 121, column: 47, scope: !315)
!346 = !DILocation(line: 121, column: 53, scope: !315)
!347 = !DILocation(line: 121, column: 26, scope: !315)
!348 = !DILocation(line: 121, column: 10, scope: !315)
!349 = !DILocation(line: 122, column: 26, scope: !315)
!350 = !DILocation(line: 122, column: 32, scope: !315)
!351 = !DILocation(line: 122, column: 5, scope: !315)
!352 = !DILocation(line: 123, column: 1, scope: !315)
!353 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !354, file: !354, line: 558, type: !355, scopeLine: 559, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!354 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!355 = !DISubroutineType(types: !356)
!356 = !{null, !357, !5}
!357 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!358 = !DILocalVariable(name: "a", arg: 1, scope: !353, file: !354, line: 558, type: !357)
!359 = !DILocation(line: 558, column: 36, scope: !353)
!360 = !DILocalVariable(name: "v", arg: 2, scope: !353, file: !354, line: 558, type: !5)
!361 = !DILocation(line: 558, column: 45, scope: !353)
!362 = !DILocation(line: 560, column: 5, scope: !353)
!363 = !{i64 2147948471}
!364 = !DILocation(line: 561, column: 23, scope: !353)
!365 = !DILocation(line: 561, column: 26, scope: !353)
!366 = !DILocation(line: 561, column: 30, scope: !353)
!367 = !DILocation(line: 561, column: 5, scope: !353)
!368 = !DILocation(line: 562, column: 5, scope: !353)
!369 = !{i64 2147948511}
!370 = !DILocation(line: 563, column: 1, scope: !353)
!371 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !354, file: !354, line: 441, type: !372, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!372 = !DISubroutineType(types: !373)
!373 = !{null, !374, !27}
!374 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!375 = !DILocalVariable(name: "a", arg: 1, scope: !371, file: !354, line: 441, type: !374)
!376 = !DILocation(line: 441, column: 34, scope: !371)
!377 = !DILocalVariable(name: "v", arg: 2, scope: !371, file: !354, line: 441, type: !27)
!378 = !DILocation(line: 441, column: 47, scope: !371)
!379 = !DILocation(line: 443, column: 5, scope: !371)
!380 = !{i64 2147947769}
!381 = !DILocation(line: 444, column: 23, scope: !371)
!382 = !DILocation(line: 444, column: 26, scope: !371)
!383 = !DILocation(line: 444, column: 30, scope: !371)
!384 = !DILocation(line: 444, column: 5, scope: !371)
!385 = !DILocation(line: 445, column: 5, scope: !371)
!386 = !{i64 2147947809}
!387 = !DILocation(line: 446, column: 1, scope: !371)
!388 = distinct !DISubprogram(name: "vatomicptr_cmpxchg", scope: !354, file: !354, line: 1259, type: !389, scopeLine: 1260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!389 = !DISubroutineType(types: !390)
!390 = !{!5, !357, !5, !5}
!391 = !DILocalVariable(name: "a", arg: 1, scope: !388, file: !354, line: 1259, type: !357)
!392 = !DILocation(line: 1259, column: 34, scope: !388)
!393 = !DILocalVariable(name: "e", arg: 2, scope: !388, file: !354, line: 1259, type: !5)
!394 = !DILocation(line: 1259, column: 43, scope: !388)
!395 = !DILocalVariable(name: "v", arg: 3, scope: !388, file: !354, line: 1259, type: !5)
!396 = !DILocation(line: 1259, column: 52, scope: !388)
!397 = !DILocalVariable(name: "exp", scope: !388, file: !354, line: 1261, type: !5)
!398 = !DILocation(line: 1261, column: 11, scope: !388)
!399 = !DILocation(line: 1261, column: 25, scope: !388)
!400 = !DILocation(line: 1262, column: 5, scope: !388)
!401 = !{i64 2147952021}
!402 = !DILocation(line: 1263, column: 34, scope: !388)
!403 = !DILocation(line: 1263, column: 37, scope: !388)
!404 = !DILocation(line: 1263, column: 55, scope: !388)
!405 = !DILocation(line: 1263, column: 5, scope: !388)
!406 = !DILocation(line: 1265, column: 5, scope: !388)
!407 = !{i64 2147952063}
!408 = !DILocation(line: 1266, column: 12, scope: !388)
!409 = !DILocation(line: 1266, column: 5, scope: !388)
!410 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !354, file: !354, line: 875, type: !411, scopeLine: 876, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!411 = !DISubroutineType(types: !412)
!412 = !{!5, !357, !5}
!413 = !DILocalVariable(name: "a", arg: 1, scope: !410, file: !354, line: 875, type: !357)
!414 = !DILocation(line: 875, column: 31, scope: !410)
!415 = !DILocalVariable(name: "v", arg: 2, scope: !410, file: !354, line: 875, type: !5)
!416 = !DILocation(line: 875, column: 40, scope: !410)
!417 = !DILocation(line: 877, column: 5, scope: !410)
!418 = !{i64 2147950109}
!419 = !DILocalVariable(name: "tmp", scope: !410, file: !354, line: 878, type: !5)
!420 = !DILocation(line: 878, column: 11, scope: !410)
!421 = !DILocation(line: 879, column: 38, scope: !410)
!422 = !DILocation(line: 879, column: 41, scope: !410)
!423 = !DILocation(line: 879, column: 53, scope: !410)
!424 = !DILocation(line: 879, column: 17, scope: !410)
!425 = !DILocation(line: 880, column: 5, scope: !410)
!426 = !{i64 2147950149}
!427 = !DILocation(line: 881, column: 12, scope: !410)
!428 = !DILocation(line: 881, column: 5, scope: !410)
!429 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !354, file: !354, line: 545, type: !355, scopeLine: 546, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!430 = !DILocalVariable(name: "a", arg: 1, scope: !429, file: !354, line: 545, type: !357)
!431 = !DILocation(line: 545, column: 36, scope: !429)
!432 = !DILocalVariable(name: "v", arg: 2, scope: !429, file: !354, line: 545, type: !5)
!433 = !DILocation(line: 545, column: 45, scope: !429)
!434 = !DILocation(line: 547, column: 5, scope: !429)
!435 = !{i64 2147948393}
!436 = !DILocation(line: 548, column: 23, scope: !429)
!437 = !DILocation(line: 548, column: 26, scope: !429)
!438 = !DILocation(line: 548, column: 30, scope: !429)
!439 = !DILocation(line: 548, column: 5, scope: !429)
!440 = !DILocation(line: 549, column: 5, scope: !429)
!441 = !{i64 2147948433}
!442 = !DILocation(line: 550, column: 1, scope: !429)
!443 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !444, file: !444, line: 4390, type: !445, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!444 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!445 = !DISubroutineType(types: !446)
!446 = !{!27, !447, !27}
!447 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !448, size: 32)
!448 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!449 = !DILocalVariable(name: "a", arg: 1, scope: !443, file: !444, line: 4390, type: !447)
!450 = !DILocation(line: 4390, column: 43, scope: !443)
!451 = !DILocalVariable(name: "c", arg: 2, scope: !443, file: !444, line: 4390, type: !27)
!452 = !DILocation(line: 4390, column: 56, scope: !443)
!453 = !DILocalVariable(name: "ret", scope: !443, file: !444, line: 4392, type: !27)
!454 = !DILocation(line: 4392, column: 15, scope: !443)
!455 = !DILocation(line: 4392, column: 21, scope: !443)
!456 = !DILocalVariable(name: "o", scope: !443, file: !444, line: 4393, type: !27)
!457 = !DILocation(line: 4393, column: 15, scope: !443)
!458 = !DILocalVariable(name: "tmp", scope: !459, file: !444, line: 4394, type: !101)
!459 = distinct !DILexicalBlock(scope: !443, file: !444, line: 4394, column: 5)
!460 = !DILocation(line: 4394, column: 5, scope: !459)
!461 = !DILocation(line: 4394, column: 5, scope: !462)
!462 = distinct !DILexicalBlock(scope: !459, file: !444, line: 4394, column: 5)
!463 = !DILocation(line: 4395, column: 9, scope: !464)
!464 = distinct !DILexicalBlock(scope: !462, file: !444, line: 4394, column: 52)
!465 = !DILocation(line: 4395, column: 9, scope: !466)
!466 = distinct !DILexicalBlock(scope: !464, file: !444, line: 4395, column: 9)
!467 = !DILocation(line: 4396, column: 15, scope: !464)
!468 = !DILocation(line: 4396, column: 13, scope: !464)
!469 = distinct !{!469, !460, !470, !129}
!470 = !DILocation(line: 4397, column: 5, scope: !459)
!471 = !DILocation(line: 4398, column: 12, scope: !443)
!472 = !DILocation(line: 4398, column: 5, scope: !443)
!473 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !354, file: !354, line: 179, type: !474, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!474 = !DISubroutineType(types: !475)
!475 = !{!27, !447}
!476 = !DILocalVariable(name: "a", arg: 1, scope: !473, file: !354, line: 179, type: !447)
!477 = !DILocation(line: 179, column: 39, scope: !473)
!478 = !DILocation(line: 181, column: 5, scope: !473)
!479 = !{i64 2147946287}
!480 = !DILocalVariable(name: "tmp", scope: !473, file: !354, line: 182, type: !27)
!481 = !DILocation(line: 182, column: 15, scope: !473)
!482 = !DILocation(line: 182, column: 49, scope: !473)
!483 = !DILocation(line: 182, column: 52, scope: !473)
!484 = !DILocation(line: 182, column: 32, scope: !473)
!485 = !DILocation(line: 183, column: 5, scope: !473)
!486 = !{i64 2147946327}
!487 = !DILocation(line: 184, column: 12, scope: !473)
!488 = !DILocation(line: 184, column: 5, scope: !473)
!489 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !354, file: !354, line: 319, type: !490, scopeLine: 320, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!490 = !DISubroutineType(types: !491)
!491 = !{!5, !492}
!492 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !493, size: 32)
!493 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!494 = !DILocalVariable(name: "a", arg: 1, scope: !489, file: !354, line: 319, type: !492)
!495 = !DILocation(line: 319, column: 41, scope: !489)
!496 = !DILocation(line: 321, column: 5, scope: !489)
!497 = !{i64 2147947067}
!498 = !DILocalVariable(name: "tmp", scope: !489, file: !354, line: 322, type: !5)
!499 = !DILocation(line: 322, column: 11, scope: !489)
!500 = !DILocation(line: 322, column: 42, scope: !489)
!501 = !DILocation(line: 322, column: 45, scope: !489)
!502 = !DILocation(line: 322, column: 25, scope: !489)
!503 = !DILocation(line: 323, column: 5, scope: !489)
!504 = !{i64 2147947107}
!505 = !DILocation(line: 324, column: 12, scope: !489)
!506 = !DILocation(line: 324, column: 5, scope: !489)
!507 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !354, file: !354, line: 1291, type: !389, scopeLine: 1292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!508 = !DILocalVariable(name: "a", arg: 1, scope: !507, file: !354, line: 1291, type: !357)
!509 = !DILocation(line: 1291, column: 38, scope: !507)
!510 = !DILocalVariable(name: "e", arg: 2, scope: !507, file: !354, line: 1291, type: !5)
!511 = !DILocation(line: 1291, column: 47, scope: !507)
!512 = !DILocalVariable(name: "v", arg: 3, scope: !507, file: !354, line: 1291, type: !5)
!513 = !DILocation(line: 1291, column: 56, scope: !507)
!514 = !DILocalVariable(name: "exp", scope: !507, file: !354, line: 1293, type: !5)
!515 = !DILocation(line: 1293, column: 11, scope: !507)
!516 = !DILocation(line: 1293, column: 25, scope: !507)
!517 = !DILocation(line: 1294, column: 5, scope: !507)
!518 = !{i64 2147952181}
!519 = !DILocation(line: 1295, column: 34, scope: !507)
!520 = !DILocation(line: 1295, column: 37, scope: !507)
!521 = !DILocation(line: 1295, column: 55, scope: !507)
!522 = !DILocation(line: 1295, column: 5, scope: !507)
!523 = !DILocation(line: 1297, column: 5, scope: !507)
!524 = !{i64 2147952223}
!525 = !DILocation(line: 1298, column: 12, scope: !507)
!526 = !DILocation(line: 1298, column: 5, scope: !507)
!527 = distinct !DISubprogram(name: "vatomicptr_await_neq_rlx", scope: !444, file: !444, line: 4358, type: !528, scopeLine: 4359, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!528 = !DISubroutineType(types: !529)
!529 = !{!5, !492, !5}
!530 = !DILocalVariable(name: "a", arg: 1, scope: !527, file: !444, line: 4358, type: !492)
!531 = !DILocation(line: 4358, column: 46, scope: !527)
!532 = !DILocalVariable(name: "c", arg: 2, scope: !527, file: !444, line: 4358, type: !5)
!533 = !DILocation(line: 4358, column: 55, scope: !527)
!534 = !DILocalVariable(name: "cur", scope: !527, file: !444, line: 4360, type: !5)
!535 = !DILocation(line: 4360, column: 11, scope: !527)
!536 = !DILocalVariable(name: "tmp", scope: !537, file: !444, line: 4361, type: !101)
!537 = distinct !DILexicalBlock(scope: !527, file: !444, line: 4361, column: 5)
!538 = !DILocation(line: 4361, column: 5, scope: !537)
!539 = !DILocation(line: 4361, column: 5, scope: !540)
!540 = distinct !DILexicalBlock(scope: !537, file: !444, line: 4361, column: 5)
!541 = !DILocation(line: 4362, column: 9, scope: !542)
!542 = distinct !DILexicalBlock(scope: !540, file: !444, line: 4361, column: 60)
!543 = !DILocation(line: 4362, column: 9, scope: !544)
!544 = distinct !DILexicalBlock(scope: !542, file: !444, line: 4362, column: 9)
!545 = distinct !{!545, !538, !546, !129}
!546 = !DILocation(line: 4363, column: 5, scope: !537)
!547 = !DILocation(line: 4364, column: 12, scope: !527)
!548 = !DILocation(line: 4364, column: 5, scope: !527)
!549 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !354, file: !354, line: 305, type: !490, scopeLine: 306, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!550 = !DILocalVariable(name: "a", arg: 1, scope: !549, file: !354, line: 305, type: !492)
!551 = !DILocation(line: 305, column: 41, scope: !549)
!552 = !DILocation(line: 307, column: 5, scope: !549)
!553 = !{i64 2147946989}
!554 = !DILocalVariable(name: "tmp", scope: !549, file: !354, line: 308, type: !5)
!555 = !DILocation(line: 308, column: 11, scope: !549)
!556 = !DILocation(line: 308, column: 42, scope: !549)
!557 = !DILocation(line: 308, column: 45, scope: !549)
!558 = !DILocation(line: 308, column: 25, scope: !549)
!559 = !DILocation(line: 309, column: 5, scope: !549)
!560 = !{i64 2147947029}
!561 = !DILocation(line: 310, column: 12, scope: !549)
!562 = !DILocation(line: 310, column: 5, scope: !549)
!563 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !354, file: !354, line: 428, type: !372, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !102)
!564 = !DILocalVariable(name: "a", arg: 1, scope: !563, file: !354, line: 428, type: !374)
!565 = !DILocation(line: 428, column: 34, scope: !563)
!566 = !DILocalVariable(name: "v", arg: 2, scope: !563, file: !354, line: 428, type: !27)
!567 = !DILocation(line: 428, column: 47, scope: !563)
!568 = !DILocation(line: 430, column: 5, scope: !563)
!569 = !{i64 2147947691}
!570 = !DILocation(line: 431, column: 23, scope: !563)
!571 = !DILocation(line: 431, column: 26, scope: !563)
!572 = !DILocation(line: 431, column: 30, scope: !563)
!573 = !DILocation(line: 431, column: 5, scope: !563)
!574 = !DILocation(line: 432, column: 5, scope: !563)
!575 = !{i64 2147947731}
!576 = !DILocation(line: 433, column: 1, scope: !563)
