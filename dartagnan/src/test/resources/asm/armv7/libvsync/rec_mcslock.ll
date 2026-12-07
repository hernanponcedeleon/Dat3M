; ModuleID = '/opt/libvsync/test/spinlock/rec_mcslock.c'
source_filename = "/opt/libvsync/test/spinlock/rec_mcslock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.rec_mcslock_s = type { %struct.mcslock_s, %struct.vatomic32_s, i32 }
%struct.mcslock_s = type { %struct.vatomicptr_s }
%struct.vatomicptr_s = type { ptr }
%struct.vatomic32_s = type { i32 }
%struct.mcs_node_s = type { %struct.vatomicptr_s, %struct.vatomic32_s }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !73
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !33
@.str.1 = private unnamed_addr constant [46 x i8] c"/opt/libvsync/include/test/boilerplate/lock.h\00", align 1, !dbg !40
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !45
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 1)\00", align 1, !dbg !49
@lock = dso_local global %struct.rec_mcslock_s { %struct.mcslock_s zeroinitializer, %struct.vatomic32_s { i32 -1 }, i32 0 }, align 4, !dbg !54
@nodes = dso_local global [3 x %struct.mcs_node_s] zeroinitializer, align 4, !dbg !68
@.str.3 = private unnamed_addr constant [23 x i8] c"this value is reserved\00", align 1, !dbg !75
@.str.4 = private unnamed_addr constant [48 x i8] c"id != (4294967295U) && \22this value is reserved\22\00", align 1, !dbg !80
@.str.5 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/include/vsync/spinlock/rec_mcslock.h\00", align 1, !dbg !85
@__PRETTY_FUNCTION__.rec_mcslock_acquire = private unnamed_addr constant [67 x i8] c"void rec_mcslock_acquire(rec_mcslock_t *, vuint32_t, mcs_node_t *)\00", align 1, !dbg !90

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !103 {
  ret void, !dbg !106
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !107 {
  ret void, !dbg !108
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !109 {
  ret void, !dbg !110
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !111 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !112
  %2 = add i32 %1, 1, !dbg !112
  store i32 %2, ptr @g_cs_x, align 4, !dbg !112
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !113
  %4 = add i32 %3, 1, !dbg !113
  store i32 %4, ptr @g_cs_y, align 4, !dbg !113
  ret void, !dbg !114
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !115 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !116
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !116
  %3 = icmp eq i32 %1, %2, !dbg !116
  br i1 %3, label %4, label %5, !dbg !119

4:                                                ; preds = %0
  br label %6, !dbg !119

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 100, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !116
  unreachable, !dbg !116

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !120
  %8 = icmp eq i32 %7, 4, !dbg !120
  br i1 %8, label %9, label %10, !dbg !123

9:                                                ; preds = %6
  br label %11, !dbg !123

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 101, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !120
  unreachable, !dbg !120

11:                                               ; preds = %9
  ret void, !dbg !124
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !125 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !130, !DIExpression(), !135)
  call void @init(), !dbg !136
  call void @verification_loop_bound(i32 noundef 4), !dbg !137
    #dbg_declare(ptr %3, !138, !DIExpression(), !140)
  store i32 0, ptr %3, align 4, !dbg !140
  br label %5, !dbg !141

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !142
  %7 = icmp ult i32 %6, 3, !dbg !144
  br i1 %7, label %8, label %17, !dbg !145

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !146
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !148
  %11 = load i32, ptr %3, align 4, !dbg !149
  %12 = inttoptr i32 %11 to ptr, !dbg !150
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !151
  br label %14, !dbg !152

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !153
  %16 = add i32 %15, 1, !dbg !153
  store i32 %16, ptr %3, align 4, !dbg !153
  br label %5, !dbg !154, !llvm.loop !155

17:                                               ; preds = %5
  call void @post(), !dbg !158
  call void @verification_loop_bound(i32 noundef 4), !dbg !159
    #dbg_declare(ptr %4, !160, !DIExpression(), !162)
  store i32 0, ptr %4, align 4, !dbg !162
  br label %18, !dbg !163

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !164
  %20 = icmp ult i32 %19, 3, !dbg !166
  br i1 %20, label %21, label %29, !dbg !167

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !168
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !170
  %24 = load i32, ptr %23, align 4, !dbg !170
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !171
  br label %26, !dbg !172

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !173
  %28 = add i32 %27, 1, !dbg !173
  store i32 %28, ptr %4, align 4, !dbg !173
  br label %18, !dbg !174, !llvm.loop !175

29:                                               ; preds = %18
  call void @check(), !dbg !177
  call void @fini(), !dbg !178
  ret i32 0, !dbg !179
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !180 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !184, !DIExpression(), !185)
  %3 = load i32, ptr %2, align 4, !dbg !186
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !187
  ret void, !dbg !188
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !189 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !192, !DIExpression(), !193)
    #dbg_declare(ptr %3, !194, !DIExpression(), !195)
  %7 = load ptr, ptr %2, align 4, !dbg !196
  %8 = ptrtoint ptr %7 to i32, !dbg !197
  store i32 %8, ptr %3, align 4, !dbg !195
  call void @verification_loop_bound(i32 noundef 2), !dbg !198
    #dbg_declare(ptr %4, !199, !DIExpression(), !201)
  store i32 0, ptr %4, align 4, !dbg !201
  br label %9, !dbg !202

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !203
  %11 = icmp eq i32 %10, 0, !dbg !205
  br i1 %11, label %21, label %12, !dbg !206

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !207
  %14 = icmp eq i32 %13, 1, !dbg !207
  br i1 %14, label %15, label %19, !dbg !207

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !207
  %17 = add i32 %16, 1, !dbg !207
  %18 = icmp ult i32 %17, 1, !dbg !207
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !208
  br label %21, !dbg !206

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !209

23:                                               ; preds = %21
  call void @verification_loop_bound(i32 noundef 3), !dbg !210
    #dbg_declare(ptr %5, !212, !DIExpression(), !214)
  store i32 0, ptr %5, align 4, !dbg !214
  br label %24, !dbg !215

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !216
  %26 = icmp eq i32 %25, 0, !dbg !218
  br i1 %26, label %36, label %27, !dbg !219

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !220
  %29 = icmp eq i32 %28, 1, !dbg !220
  br i1 %29, label %30, label %34, !dbg !220

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !220
  %32 = add i32 %31, 1, !dbg !220
  %33 = icmp ult i32 %32, 2, !dbg !220
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !221
  br label %36, !dbg !219

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !222

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !223
  call void @acquire(i32 noundef %39), !dbg !225
  call void @cs(), !dbg !226
  br label %40, !dbg !227

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !228
  %42 = add nsw i32 %41, 1, !dbg !228
  store i32 %42, ptr %5, align 4, !dbg !228
  br label %24, !dbg !229, !llvm.loop !230

43:                                               ; preds = %36
  call void @verification_loop_bound(i32 noundef 3), !dbg !232
    #dbg_declare(ptr %6, !233, !DIExpression(), !235)
  store i32 0, ptr %6, align 4, !dbg !235
  br label %44, !dbg !236

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !237
  %46 = icmp eq i32 %45, 0, !dbg !239
  br i1 %46, label %56, label %47, !dbg !240

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !241
  %49 = icmp eq i32 %48, 1, !dbg !241
  br i1 %49, label %50, label %54, !dbg !241

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !241
  %52 = add i32 %51, 1, !dbg !241
  %53 = icmp ult i32 %52, 2, !dbg !241
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !242
  br label %56, !dbg !240

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !243

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !244
  call void @release(i32 noundef %59), !dbg !246
  br label %60, !dbg !247

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !248
  %62 = add nsw i32 %61, 1, !dbg !248
  store i32 %62, ptr %6, align 4, !dbg !248
  br label %44, !dbg !249, !llvm.loop !250

63:                                               ; preds = %56
  br label %64, !dbg !252

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !253
  %66 = add nsw i32 %65, 1, !dbg !253
  store i32 %66, ptr %4, align 4, !dbg !253
  br label %9, !dbg !254, !llvm.loop !255

67:                                               ; preds = %21
  ret ptr null, !dbg !257
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !258 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !259, !DIExpression(), !260)
  %3 = load i32, ptr %2, align 4, !dbg !261
  %4 = load i32, ptr %2, align 4, !dbg !262
  %5 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i32 0, i32 %4, !dbg !263
  call void @rec_mcslock_acquire(ptr noundef @lock, i32 noundef %3, ptr noundef %5), !dbg !264
  ret void, !dbg !265
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_mcslock_acquire(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 !dbg !266 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !270, !DIExpression(), !271)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !272, !DIExpression(), !271)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !273, !DIExpression(), !271)
  %7 = load i32, ptr %5, align 4, !dbg !274
  %8 = icmp ne i32 %7, -1, !dbg !274
  br i1 %8, label %9, label %11, !dbg !274

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !277

10:                                               ; preds = %9
  br label %12, !dbg !277

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.5, i32 noundef 28, ptr noundef @__PRETTY_FUNCTION__.rec_mcslock_acquire) #4, !dbg !274
  unreachable, !dbg !274

12:                                               ; preds = %10
  %13 = load ptr, ptr %4, align 4, !dbg !278
  %14 = getelementptr inbounds %struct.rec_mcslock_s, ptr %13, i32 0, i32 1, !dbg !278
  %15 = call i32 @vatomic32_read_rlx(ptr noundef %14), !dbg !278
  %16 = load i32, ptr %5, align 4, !dbg !278
  %17 = icmp eq i32 %15, %16, !dbg !278
  br i1 %17, label %18, label %23, !dbg !271

18:                                               ; preds = %12
  %19 = load ptr, ptr %4, align 4, !dbg !280
  %20 = getelementptr inbounds %struct.rec_mcslock_s, ptr %19, i32 0, i32 2, !dbg !280
  %21 = load i32, ptr %20, align 4, !dbg !280
  %22 = add i32 %21, 1, !dbg !280
  store i32 %22, ptr %20, align 4, !dbg !280
  br label %30, !dbg !280

23:                                               ; preds = %12
  %24 = load ptr, ptr %4, align 4, !dbg !271
  %25 = getelementptr inbounds %struct.rec_mcslock_s, ptr %24, i32 0, i32 0, !dbg !271
  %26 = load ptr, ptr %6, align 4, !dbg !271
  call void @mcslock_acquire(ptr noundef %25, ptr noundef %26), !dbg !271
  %27 = load ptr, ptr %4, align 4, !dbg !271
  %28 = getelementptr inbounds %struct.rec_mcslock_s, ptr %27, i32 0, i32 1, !dbg !271
  %29 = load i32, ptr %5, align 4, !dbg !271
  call void @vatomic32_write_rlx(ptr noundef %28, i32 noundef %29), !dbg !271
  br label %30, !dbg !271

30:                                               ; preds = %23, %18
  ret void, !dbg !271
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !282 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !283, !DIExpression(), !284)
  %3 = load i32, ptr %2, align 4, !dbg !285
  %4 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i32 0, i32 %3, !dbg !286
  call void @rec_mcslock_release(ptr noundef @lock, ptr noundef %4), !dbg !287
  ret void, !dbg !288
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !289 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !292, !DIExpression(), !293)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !294, !DIExpression(), !293)
  %5 = load ptr, ptr %3, align 4, !dbg !295
  %6 = getelementptr inbounds %struct.rec_mcslock_s, ptr %5, i32 0, i32 2, !dbg !295
  %7 = load i32, ptr %6, align 4, !dbg !295
  %8 = icmp eq i32 %7, 0, !dbg !295
  br i1 %8, label %9, label %15, !dbg !293

9:                                                ; preds = %2
  %10 = load ptr, ptr %3, align 4, !dbg !297
  %11 = getelementptr inbounds %struct.rec_mcslock_s, ptr %10, i32 0, i32 1, !dbg !297
  call void @vatomic32_write_rlx(ptr noundef %11, i32 noundef -1), !dbg !297
  %12 = load ptr, ptr %3, align 4, !dbg !297
  %13 = getelementptr inbounds %struct.rec_mcslock_s, ptr %12, i32 0, i32 0, !dbg !297
  %14 = load ptr, ptr %4, align 4, !dbg !297
  call void @mcslock_release(ptr noundef %13, ptr noundef %14), !dbg !297
  br label %20, !dbg !297

15:                                               ; preds = %2
  %16 = load ptr, ptr %3, align 4, !dbg !299
  %17 = getelementptr inbounds %struct.rec_mcslock_s, ptr %16, i32 0, i32 2, !dbg !299
  %18 = load i32, ptr %17, align 4, !dbg !299
  %19 = add i32 %18, -1, !dbg !299
  store i32 %19, ptr %17, align 4, !dbg !299
  br label %20

20:                                               ; preds = %15, %9
  ret void, !dbg !293
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !301 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !306, !DIExpression(), !307)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !308, !srcloc !309
    #dbg_declare(ptr %3, !310, !DIExpression(), !311)
  %5 = load ptr, ptr %2, align 4, !dbg !312
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !313
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !314
  store i32 %7, ptr %4, align 4, !dbg !314
  %8 = load i32, ptr %4, align 4, !dbg !314
  store i32 %8, ptr %3, align 4, !dbg !311
  call void asm sideeffect "", "~{memory}"() #5, !dbg !315, !srcloc !316
  %9 = load i32, ptr %3, align 4, !dbg !317
  ret i32 %9, !dbg !318
}

; Function Attrs: noinline nounwind optnone
define internal void @mcslock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !319 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !323, !DIExpression(), !324)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !325, !DIExpression(), !326)
    #dbg_declare(ptr %5, !327, !DIExpression(), !328)
  %6 = load ptr, ptr %4, align 4, !dbg !329
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !330
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !331
  %8 = load ptr, ptr %4, align 4, !dbg !332
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !333
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !334
  %10 = load ptr, ptr %3, align 4, !dbg !335
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !336
  %12 = load ptr, ptr %4, align 4, !dbg !337
  %13 = call ptr @vatomicptr_xchg(ptr noundef %11, ptr noundef %12), !dbg !338
  store ptr %13, ptr %5, align 4, !dbg !339
  %14 = load ptr, ptr %5, align 4, !dbg !340
  %15 = icmp ne ptr %14, null, !dbg !340
  br i1 %15, label %16, label %23, !dbg !342

16:                                               ; preds = %2
  %17 = load ptr, ptr %5, align 4, !dbg !343
  %18 = getelementptr inbounds %struct.mcs_node_s, ptr %17, i32 0, i32 0, !dbg !345
  %19 = load ptr, ptr %4, align 4, !dbg !346
  call void @vatomicptr_write_rel(ptr noundef %18, ptr noundef %19), !dbg !347
  %20 = load ptr, ptr %4, align 4, !dbg !348
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 1, !dbg !349
  %22 = call i32 @vatomic32_await_eq_acq(ptr noundef %21, i32 noundef 0), !dbg !350
  br label %23, !dbg !351

23:                                               ; preds = %16, %2
  ret void, !dbg !352
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !353 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !356, !DIExpression(), !357)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !358, !DIExpression(), !359)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !360, !srcloc !361
  %6 = load ptr, ptr %3, align 4, !dbg !362
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !363
  %8 = load i32, ptr %4, align 4, !dbg !364
  store i32 %8, ptr %5, align 4, !dbg !365
  %9 = load i32, ptr %5, align 4, !dbg !365
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !365
  call void asm sideeffect "", "~{memory}"() #5, !dbg !366, !srcloc !367
  ret void, !dbg !368
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !369 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !373, !DIExpression(), !374)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !375, !DIExpression(), !376)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !377, !srcloc !378
  %6 = load ptr, ptr %3, align 4, !dbg !379
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !380
  %8 = load ptr, ptr %4, align 4, !dbg !381
  store ptr %8, ptr %5, align 4, !dbg !382
  %9 = load i32, ptr %5, align 4, !dbg !382
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !382
  call void asm sideeffect "", "~{memory}"() #5, !dbg !383, !srcloc !384
  ret void, !dbg !385
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !386 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !389, !DIExpression(), !390)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !391, !DIExpression(), !392)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !393, !srcloc !394
    #dbg_declare(ptr %5, !395, !DIExpression(), !396)
  %8 = load ptr, ptr %3, align 4, !dbg !397
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !398
  %10 = load ptr, ptr %4, align 4, !dbg !399
  store ptr %10, ptr %6, align 4, !dbg !400
  %11 = load i32, ptr %6, align 4, !dbg !400
  %12 = atomicrmw xchg ptr %9, i32 %11 seq_cst, align 4, !dbg !400
  store i32 %12, ptr %7, align 4, !dbg !400
  %13 = load ptr, ptr %7, align 4, !dbg !400
  store ptr %13, ptr %5, align 4, !dbg !396
  call void asm sideeffect "", "~{memory}"() #5, !dbg !401, !srcloc !402
  %14 = load ptr, ptr %5, align 4, !dbg !403
  ret ptr %14, !dbg !404
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !405 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !406, !DIExpression(), !407)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !408, !DIExpression(), !409)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !410, !srcloc !411
  %6 = load ptr, ptr %3, align 4, !dbg !412
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !413
  %8 = load ptr, ptr %4, align 4, !dbg !414
  store ptr %8, ptr %5, align 4, !dbg !415
  %9 = load i32, ptr %5, align 4, !dbg !415
  store atomic i32 %9, ptr %7 release, align 4, !dbg !415
  call void asm sideeffect "", "~{memory}"() #5, !dbg !416, !srcloc !417
  ret void, !dbg !418
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !419 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !423, !DIExpression(), !424)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !425, !DIExpression(), !426)
    #dbg_declare(ptr %5, !427, !DIExpression(), !428)
  %7 = load i32, ptr %4, align 4, !dbg !429
  store i32 %7, ptr %5, align 4, !dbg !428
    #dbg_declare(ptr %6, !430, !DIExpression(), !431)
  store i32 0, ptr %6, align 4, !dbg !431
  call void @verification_loop_begin(), !dbg !432
  br label %8, !dbg !432

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !434
  %9 = load ptr, ptr %3, align 4, !dbg !434
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !434
  store i32 %10, ptr %6, align 4, !dbg !434
  %11 = load i32, ptr %4, align 4, !dbg !434
  %12 = icmp ne i32 %10, %11, !dbg !434
  br i1 %12, label %13, label %14, !dbg !434

13:                                               ; preds = %8
  br label %15, !dbg !434

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !434
  br label %15, !dbg !434

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !434
  %17 = icmp ne i32 %16, 0, !dbg !432
  br i1 %17, label %18, label %23, !dbg !432

18:                                               ; preds = %15
  br label %19, !dbg !436

19:                                               ; preds = %18
  br label %20, !dbg !438

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !440
  store i32 %21, ptr %5, align 4, !dbg !441
  br label %22, !dbg !442

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !434
  br label %8, !dbg !434, !llvm.loop !443

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !445
  ret i32 %24, !dbg !446
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !447 {
  ret void, !dbg !448
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !449 {
  ret void, !dbg !450
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !451 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !452, !DIExpression(), !453)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !454, !srcloc !455
    #dbg_declare(ptr %3, !456, !DIExpression(), !457)
  %5 = load ptr, ptr %2, align 4, !dbg !458
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !459
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !460
  store i32 %7, ptr %4, align 4, !dbg !460
  %8 = load i32, ptr %4, align 4, !dbg !460
  store i32 %8, ptr %3, align 4, !dbg !457
  call void asm sideeffect "", "~{memory}"() #5, !dbg !461, !srcloc !462
  %9 = load i32, ptr %3, align 4, !dbg !463
  ret i32 %9, !dbg !464
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !465 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !468, !DIExpression(), !469)
  ret void, !dbg !470
}

; Function Attrs: noinline nounwind optnone
define internal void @mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !471 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !472, !DIExpression(), !473)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !474, !DIExpression(), !475)
    #dbg_declare(ptr %5, !476, !DIExpression(), !477)
  %6 = load ptr, ptr %4, align 4, !dbg !478
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !480
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !481
  %9 = icmp eq ptr %8, null, !dbg !482
  br i1 %9, label %10, label %23, !dbg !483

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 4, !dbg !484
  %12 = getelementptr inbounds %struct.mcslock_s, ptr %11, i32 0, i32 0, !dbg !486
  %13 = load ptr, ptr %4, align 4, !dbg !487
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !488
  store ptr %14, ptr %5, align 4, !dbg !489
  %15 = load ptr, ptr %5, align 4, !dbg !490
  %16 = load ptr, ptr %4, align 4, !dbg !492
  %17 = icmp eq ptr %15, %16, !dbg !493
  br i1 %17, label %18, label %19, !dbg !494

18:                                               ; preds = %10
  br label %29, !dbg !495

19:                                               ; preds = %10
  %20 = load ptr, ptr %4, align 4, !dbg !497
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 0, !dbg !498
  %22 = call ptr @vatomicptr_await_neq_rlx(ptr noundef %21, ptr noundef null), !dbg !499
  br label %23, !dbg !500

23:                                               ; preds = %19, %2
  %24 = load ptr, ptr %4, align 4, !dbg !501
  %25 = getelementptr inbounds %struct.mcs_node_s, ptr %24, i32 0, i32 0, !dbg !502
  %26 = call ptr @vatomicptr_read_acq(ptr noundef %25), !dbg !503
  store ptr %26, ptr %5, align 4, !dbg !504
  %27 = load ptr, ptr %5, align 4, !dbg !505
  %28 = getelementptr inbounds %struct.mcs_node_s, ptr %27, i32 0, i32 1, !dbg !506
  call void @vatomic32_write_rel(ptr noundef %28, i32 noundef 0), !dbg !507
  br label %29, !dbg !508

29:                                               ; preds = %23, %18
  ret void, !dbg !508
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !509 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !512, !DIExpression(), !513)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !514, !srcloc !515
    #dbg_declare(ptr %3, !516, !DIExpression(), !517)
  %5 = load ptr, ptr %2, align 4, !dbg !518
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !519
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !520
  store i32 %7, ptr %4, align 4, !dbg !520
  %8 = load ptr, ptr %4, align 4, !dbg !520
  store ptr %8, ptr %3, align 4, !dbg !517
  call void asm sideeffect "", "~{memory}"() #5, !dbg !521, !srcloc !522
  %9 = load ptr, ptr %3, align 4, !dbg !523
  ret ptr %9, !dbg !524
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !525 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !528, !DIExpression(), !529)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !530, !DIExpression(), !531)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !532, !DIExpression(), !533)
    #dbg_declare(ptr %7, !534, !DIExpression(), !535)
  %10 = load ptr, ptr %5, align 4, !dbg !536
  store ptr %10, ptr %7, align 4, !dbg !535
  call void asm sideeffect "", "~{memory}"() #5, !dbg !537, !srcloc !538
  %11 = load ptr, ptr %4, align 4, !dbg !539
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !540
  %13 = load ptr, ptr %6, align 4, !dbg !541
  store ptr %13, ptr %8, align 4, !dbg !542
  %14 = load i32, ptr %7, align 4, !dbg !542
  %15 = load i32, ptr %8, align 4, !dbg !542
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !542
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !542
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !542
  br i1 %18, label %20, label %19, !dbg !542

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !542
  br label %20, !dbg !542

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !542
  store i8 %21, ptr %9, align 1, !dbg !542
  %22 = load i8, ptr %9, align 1, !dbg !542
  %23 = trunc i8 %22 to i1, !dbg !542
  call void asm sideeffect "", "~{memory}"() #5, !dbg !543, !srcloc !544
  %24 = load ptr, ptr %7, align 4, !dbg !545
  ret ptr %24, !dbg !546
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_neq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !547 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !548, !DIExpression(), !549)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !550, !DIExpression(), !551)
    #dbg_declare(ptr %5, !552, !DIExpression(), !553)
  store ptr null, ptr %5, align 4, !dbg !553
  call void @verification_loop_begin(), !dbg !554
  br label %6, !dbg !554

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !556
  %7 = load ptr, ptr %3, align 4, !dbg !556
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !556
  store ptr %8, ptr %5, align 4, !dbg !556
  %9 = load ptr, ptr %5, align 4, !dbg !556
  %10 = load ptr, ptr %4, align 4, !dbg !556
  %11 = icmp eq ptr %9, %10, !dbg !556
  br i1 %11, label %12, label %13, !dbg !556

12:                                               ; preds = %6
  br label %14, !dbg !556

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !556
  br label %14, !dbg !556

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !556
  %16 = icmp ne i32 %15, 0, !dbg !554
  br i1 %16, label %17, label %21, !dbg !554

17:                                               ; preds = %14
  br label %18, !dbg !558

18:                                               ; preds = %17
  br label %19, !dbg !560

19:                                               ; preds = %18
  br label %20, !dbg !562

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !556
  br label %6, !dbg !556, !llvm.loop !563

21:                                               ; preds = %14
  %22 = load ptr, ptr %5, align 4, !dbg !565
  ret ptr %22, !dbg !566
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !567 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !568, !DIExpression(), !569)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !570, !srcloc !571
    #dbg_declare(ptr %3, !572, !DIExpression(), !573)
  %5 = load ptr, ptr %2, align 4, !dbg !574
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !575
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !576
  store i32 %7, ptr %4, align 4, !dbg !576
  %8 = load ptr, ptr %4, align 4, !dbg !576
  store ptr %8, ptr %3, align 4, !dbg !573
  call void asm sideeffect "", "~{memory}"() #5, !dbg !577, !srcloc !578
  %9 = load ptr, ptr %3, align 4, !dbg !579
  ret ptr %9, !dbg !580
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !581 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !582, !DIExpression(), !583)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !584, !DIExpression(), !585)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !586, !srcloc !587
  %6 = load ptr, ptr %3, align 4, !dbg !588
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !589
  %8 = load i32, ptr %4, align 4, !dbg !590
  store i32 %8, ptr %5, align 4, !dbg !591
  %9 = load i32, ptr %5, align 4, !dbg !591
  store atomic i32 %9, ptr %7 release, align 4, !dbg !591
  call void asm sideeffect "", "~{memory}"() #5, !dbg !592, !srcloc !593
  ret void, !dbg !594
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!95, !96, !97, !98, !99, !100, !101}
!llvm.ident = !{!102}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !35, line: 88, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !32, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rec_mcslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "47bd7180a7fa638ba7960340a481eece")
!4 = !{!5, !6, !11, !16}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !12)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !13, line: 26, baseType: !14)
!13 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !15, line: 42, baseType: !10)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcs_node_t", file: !18, line: 35, baseType: !19)
!18 = !DIFile(filename: "libvsync/include/vsync/spinlock/mcslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9d99c35ff9bf408394d7b0e7228e6dd0")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcs_node_s", file: !18, line: 32, size: 64, elements: !20)
!20 = !{!21, !27}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !19, file: !18, line: 33, baseType: !22, size: 32, align: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !23, line: 45, baseType: !24)
!23 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !23, line: 43, size: 32, align: 32, elements: !25)
!25 = !{!26}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !24, file: !23, line: 44, baseType: !5, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !19, file: !18, line: 34, baseType: !28, size: 32, align: 32, offset: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !23, line: 35, baseType: !29)
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !23, line: 33, size: 32, align: 32, elements: !30)
!30 = !{!31}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !29, file: !23, line: 34, baseType: !11, size: 32)
!32 = !{!33, !40, !45, !49, !54, !68, !0, !73, !75, !80, !85, !90}
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !35, line: 100, type: !36, isLocal: true, isDefinition: true)
!35 = !DIFile(filename: "libvsync/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d689a6987f72148dad99548d545cde0a")
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 136, elements: !38)
!37 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!38 = !{!39}
!39 = !DISubrange(count: 17)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !35, line: 100, type: !42, isLocal: true, isDefinition: true)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 368, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 46)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(scope: null, file: !35, line: 100, type: !47, isLocal: true, isDefinition: true)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 136, elements: !38)
!48 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !37)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(scope: null, file: !35, line: 101, type: !51, isLocal: true, isDefinition: true)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 176, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 22)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !56, line: 11, type: !57, isLocal: false, isDefinition: true)
!56 = !DIFile(filename: "libvsync/test/spinlock/rec_mcslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "47bd7180a7fa638ba7960340a481eece")
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "rec_mcslock_t", file: !58, line: 26, baseType: !59)
!58 = !DIFile(filename: "libvsync/include/vsync/spinlock/rec_mcslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8a40b9590b28f6b8eb01ef774189182e")
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rec_mcslock_s", file: !58, line: 26, size: 96, elements: !60)
!60 = !{!61, !66, !67}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !59, file: !58, line: 26, baseType: !62, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcslock_t", file: !18, line: 40, baseType: !63)
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcslock_s", file: !18, line: 38, size: 32, elements: !64)
!64 = !{!65}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !63, file: !18, line: 39, baseType: !22, size: 32, align: 32)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !59, file: !58, line: 26, baseType: !28, size: 32, align: 32, offset: 32)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !59, file: !58, line: 26, baseType: !11, size: 32, offset: 64)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !56, line: 12, type: !70, isLocal: false, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 3)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !35, line: 89, type: !11, isLocal: true, isDefinition: true)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !58, line: 26, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 184, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 23)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !58, line: 26, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 384, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 48)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !58, line: 26, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 408, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 51)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(scope: null, file: !58, line: 26, type: !92, isLocal: true, isDefinition: true)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 536, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 67)
!95 = !{i32 7, !"Dwarf Version", i32 5}
!96 = !{i32 2, !"Debug Info Version", i32 3}
!97 = !{i32 1, !"wchar_size", i32 4}
!98 = !{i32 1, !"min_enum_size", i32 4}
!99 = !{i32 8, !"PIC Level", i32 2}
!100 = !{i32 7, !"PIE Level", i32 2}
!101 = !{i32 7, !"frame-pointer", i32 2}
!102 = !{!"Debian clang version 19.1.7 (3+b1)"}
!103 = distinct !DISubprogram(name: "init", scope: !35, file: !35, line: 56, type: !104, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!104 = !DISubroutineType(types: !105)
!105 = !{null}
!106 = !DILocation(line: 58, column: 1, scope: !103)
!107 = distinct !DISubprogram(name: "post", scope: !35, file: !35, line: 65, type: !104, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!108 = !DILocation(line: 67, column: 1, scope: !107)
!109 = distinct !DISubprogram(name: "fini", scope: !35, file: !35, line: 74, type: !104, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!110 = !DILocation(line: 76, column: 1, scope: !109)
!111 = distinct !DISubprogram(name: "cs", scope: !35, file: !35, line: 92, type: !104, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!112 = !DILocation(line: 94, column: 11, scope: !111)
!113 = !DILocation(line: 95, column: 11, scope: !111)
!114 = !DILocation(line: 96, column: 1, scope: !111)
!115 = distinct !DISubprogram(name: "check", scope: !35, file: !35, line: 98, type: !104, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!116 = !DILocation(line: 100, column: 5, scope: !117)
!117 = distinct !DILexicalBlock(scope: !118, file: !35, line: 100, column: 5)
!118 = distinct !DILexicalBlock(scope: !115, file: !35, line: 100, column: 5)
!119 = !DILocation(line: 100, column: 5, scope: !118)
!120 = !DILocation(line: 101, column: 5, scope: !121)
!121 = distinct !DILexicalBlock(scope: !122, file: !35, line: 101, column: 5)
!122 = distinct !DILexicalBlock(scope: !115, file: !35, line: 101, column: 5)
!123 = !DILocation(line: 101, column: 5, scope: !122)
!124 = !DILocation(line: 102, column: 1, scope: !115)
!125 = distinct !DISubprogram(name: "main", scope: !35, file: !35, line: 137, type: !126, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !129)
!126 = !DISubroutineType(types: !127)
!127 = !{!128}
!128 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!129 = !{}
!130 = !DILocalVariable(name: "t", scope: !125, file: !35, line: 139, type: !131)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !132, size: 96, elements: !71)
!132 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !133, line: 27, baseType: !134)
!133 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!134 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!135 = !DILocation(line: 139, column: 15, scope: !125)
!136 = !DILocation(line: 147, column: 5, scope: !125)
!137 = !DILocation(line: 149, column: 5, scope: !125)
!138 = !DILocalVariable(name: "i", scope: !139, file: !35, line: 150, type: !6)
!139 = distinct !DILexicalBlock(scope: !125, file: !35, line: 150, column: 5)
!140 = !DILocation(line: 150, column: 21, scope: !139)
!141 = !DILocation(line: 150, column: 10, scope: !139)
!142 = !DILocation(line: 150, column: 28, scope: !143)
!143 = distinct !DILexicalBlock(scope: !139, file: !35, line: 150, column: 5)
!144 = !DILocation(line: 150, column: 30, scope: !143)
!145 = !DILocation(line: 150, column: 5, scope: !139)
!146 = !DILocation(line: 151, column: 33, scope: !147)
!147 = distinct !DILexicalBlock(scope: !143, file: !35, line: 150, column: 47)
!148 = !DILocation(line: 151, column: 31, scope: !147)
!149 = !DILocation(line: 151, column: 53, scope: !147)
!150 = !DILocation(line: 151, column: 45, scope: !147)
!151 = !DILocation(line: 151, column: 15, scope: !147)
!152 = !DILocation(line: 152, column: 5, scope: !147)
!153 = !DILocation(line: 150, column: 43, scope: !143)
!154 = !DILocation(line: 150, column: 5, scope: !143)
!155 = distinct !{!155, !145, !156, !157}
!156 = !DILocation(line: 152, column: 5, scope: !139)
!157 = !{!"llvm.loop.mustprogress"}
!158 = !DILocation(line: 154, column: 5, scope: !125)
!159 = !DILocation(line: 156, column: 5, scope: !125)
!160 = !DILocalVariable(name: "i", scope: !161, file: !35, line: 157, type: !6)
!161 = distinct !DILexicalBlock(scope: !125, file: !35, line: 157, column: 5)
!162 = !DILocation(line: 157, column: 21, scope: !161)
!163 = !DILocation(line: 157, column: 10, scope: !161)
!164 = !DILocation(line: 157, column: 28, scope: !165)
!165 = distinct !DILexicalBlock(scope: !161, file: !35, line: 157, column: 5)
!166 = !DILocation(line: 157, column: 30, scope: !165)
!167 = !DILocation(line: 157, column: 5, scope: !161)
!168 = !DILocation(line: 158, column: 30, scope: !169)
!169 = distinct !DILexicalBlock(scope: !165, file: !35, line: 157, column: 47)
!170 = !DILocation(line: 158, column: 28, scope: !169)
!171 = !DILocation(line: 158, column: 15, scope: !169)
!172 = !DILocation(line: 159, column: 5, scope: !169)
!173 = !DILocation(line: 157, column: 43, scope: !165)
!174 = !DILocation(line: 157, column: 5, scope: !165)
!175 = distinct !{!175, !167, !176, !157}
!176 = !DILocation(line: 159, column: 5, scope: !161)
!177 = !DILocation(line: 166, column: 5, scope: !125)
!178 = !DILocation(line: 167, column: 5, scope: !125)
!179 = !DILocation(line: 169, column: 5, scope: !125)
!180 = distinct !DISubprogram(name: "verification_loop_bound", scope: !181, file: !181, line: 79, type: !182, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!181 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!182 = !DISubroutineType(types: !183)
!183 = !{null, !11}
!184 = !DILocalVariable(name: "bound", arg: 1, scope: !180, file: !181, line: 79, type: !11)
!185 = !DILocation(line: 79, column: 35, scope: !180)
!186 = !DILocation(line: 81, column: 27, scope: !180)
!187 = !DILocation(line: 81, column: 5, scope: !180)
!188 = !DILocation(line: 82, column: 1, scope: !180)
!189 = distinct !DISubprogram(name: "run", scope: !35, file: !35, line: 112, type: !190, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!190 = !DISubroutineType(types: !191)
!191 = !{!5, !5}
!192 = !DILocalVariable(name: "arg", arg: 1, scope: !189, file: !35, line: 112, type: !5)
!193 = !DILocation(line: 112, column: 11, scope: !189)
!194 = !DILocalVariable(name: "tid", scope: !189, file: !35, line: 114, type: !11)
!195 = !DILocation(line: 114, column: 15, scope: !189)
!196 = !DILocation(line: 114, column: 33, scope: !189)
!197 = !DILocation(line: 114, column: 21, scope: !189)
!198 = !DILocation(line: 118, column: 5, scope: !189)
!199 = !DILocalVariable(name: "i", scope: !200, file: !35, line: 119, type: !128)
!200 = distinct !DILexicalBlock(scope: !189, file: !35, line: 119, column: 5)
!201 = !DILocation(line: 119, column: 14, scope: !200)
!202 = !DILocation(line: 119, column: 10, scope: !200)
!203 = !DILocation(line: 119, column: 21, scope: !204)
!204 = distinct !DILexicalBlock(scope: !200, file: !35, line: 119, column: 5)
!205 = !DILocation(line: 119, column: 23, scope: !204)
!206 = !DILocation(line: 119, column: 28, scope: !204)
!207 = !DILocation(line: 119, column: 31, scope: !204)
!208 = !DILocation(line: 0, scope: !204)
!209 = !DILocation(line: 119, column: 5, scope: !200)
!210 = !DILocation(line: 123, column: 9, scope: !211)
!211 = distinct !DILexicalBlock(scope: !204, file: !35, line: 119, column: 63)
!212 = !DILocalVariable(name: "j", scope: !213, file: !35, line: 124, type: !128)
!213 = distinct !DILexicalBlock(scope: !211, file: !35, line: 124, column: 9)
!214 = !DILocation(line: 124, column: 18, scope: !213)
!215 = !DILocation(line: 124, column: 14, scope: !213)
!216 = !DILocation(line: 124, column: 25, scope: !217)
!217 = distinct !DILexicalBlock(scope: !213, file: !35, line: 124, column: 9)
!218 = !DILocation(line: 124, column: 27, scope: !217)
!219 = !DILocation(line: 124, column: 32, scope: !217)
!220 = !DILocation(line: 124, column: 35, scope: !217)
!221 = !DILocation(line: 0, scope: !217)
!222 = !DILocation(line: 124, column: 9, scope: !213)
!223 = !DILocation(line: 125, column: 21, scope: !224)
!224 = distinct !DILexicalBlock(scope: !217, file: !35, line: 124, column: 67)
!225 = !DILocation(line: 125, column: 13, scope: !224)
!226 = !DILocation(line: 126, column: 13, scope: !224)
!227 = !DILocation(line: 127, column: 9, scope: !224)
!228 = !DILocation(line: 124, column: 63, scope: !217)
!229 = !DILocation(line: 124, column: 9, scope: !217)
!230 = distinct !{!230, !222, !231, !157}
!231 = !DILocation(line: 127, column: 9, scope: !213)
!232 = !DILocation(line: 128, column: 9, scope: !211)
!233 = !DILocalVariable(name: "j", scope: !234, file: !35, line: 129, type: !128)
!234 = distinct !DILexicalBlock(scope: !211, file: !35, line: 129, column: 9)
!235 = !DILocation(line: 129, column: 18, scope: !234)
!236 = !DILocation(line: 129, column: 14, scope: !234)
!237 = !DILocation(line: 129, column: 25, scope: !238)
!238 = distinct !DILexicalBlock(scope: !234, file: !35, line: 129, column: 9)
!239 = !DILocation(line: 129, column: 27, scope: !238)
!240 = !DILocation(line: 129, column: 32, scope: !238)
!241 = !DILocation(line: 129, column: 35, scope: !238)
!242 = !DILocation(line: 0, scope: !238)
!243 = !DILocation(line: 129, column: 9, scope: !234)
!244 = !DILocation(line: 130, column: 21, scope: !245)
!245 = distinct !DILexicalBlock(scope: !238, file: !35, line: 129, column: 67)
!246 = !DILocation(line: 130, column: 13, scope: !245)
!247 = !DILocation(line: 131, column: 9, scope: !245)
!248 = !DILocation(line: 129, column: 63, scope: !238)
!249 = !DILocation(line: 129, column: 9, scope: !238)
!250 = distinct !{!250, !243, !251, !157}
!251 = !DILocation(line: 131, column: 9, scope: !234)
!252 = !DILocation(line: 132, column: 5, scope: !211)
!253 = !DILocation(line: 119, column: 59, scope: !204)
!254 = !DILocation(line: 119, column: 5, scope: !204)
!255 = distinct !{!255, !209, !256, !157}
!256 = !DILocation(line: 132, column: 5, scope: !200)
!257 = !DILocation(line: 133, column: 5, scope: !189)
!258 = distinct !DISubprogram(name: "acquire", scope: !56, file: !56, line: 15, type: !182, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !129)
!259 = !DILocalVariable(name: "tid", arg: 1, scope: !258, file: !56, line: 15, type: !11)
!260 = !DILocation(line: 15, column: 19, scope: !258)
!261 = !DILocation(line: 17, column: 32, scope: !258)
!262 = !DILocation(line: 17, column: 44, scope: !258)
!263 = !DILocation(line: 17, column: 38, scope: !258)
!264 = !DILocation(line: 17, column: 5, scope: !258)
!265 = !DILocation(line: 18, column: 1, scope: !258)
!266 = distinct !DISubprogram(name: "rec_mcslock_acquire", scope: !58, file: !58, line: 26, type: !267, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!267 = !DISubroutineType(types: !268)
!268 = !{null, !269, !11, !16}
!269 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!270 = !DILocalVariable(name: "l", arg: 1, scope: !266, file: !58, line: 26, type: !269)
!271 = !DILocation(line: 26, column: 1, scope: !266)
!272 = !DILocalVariable(name: "id", arg: 2, scope: !266, file: !58, line: 26, type: !11)
!273 = !DILocalVariable(name: "ctx", arg: 3, scope: !266, file: !58, line: 26, type: !16)
!274 = !DILocation(line: 26, column: 1, scope: !275)
!275 = distinct !DILexicalBlock(scope: !276, file: !58, line: 26, column: 1)
!276 = distinct !DILexicalBlock(scope: !266, file: !58, line: 26, column: 1)
!277 = !DILocation(line: 26, column: 1, scope: !276)
!278 = !DILocation(line: 26, column: 1, scope: !279)
!279 = distinct !DILexicalBlock(scope: !266, file: !58, line: 26, column: 1)
!280 = !DILocation(line: 26, column: 1, scope: !281)
!281 = distinct !DILexicalBlock(scope: !279, file: !58, line: 26, column: 1)
!282 = distinct !DISubprogram(name: "release", scope: !56, file: !56, line: 21, type: !182, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !129)
!283 = !DILocalVariable(name: "tid", arg: 1, scope: !282, file: !56, line: 21, type: !11)
!284 = !DILocation(line: 21, column: 19, scope: !282)
!285 = !DILocation(line: 23, column: 39, scope: !282)
!286 = !DILocation(line: 23, column: 33, scope: !282)
!287 = !DILocation(line: 23, column: 5, scope: !282)
!288 = !DILocation(line: 24, column: 1, scope: !282)
!289 = distinct !DISubprogram(name: "rec_mcslock_release", scope: !58, file: !58, line: 26, type: !290, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!290 = !DISubroutineType(types: !291)
!291 = !{null, !269, !16}
!292 = !DILocalVariable(name: "l", arg: 1, scope: !289, file: !58, line: 26, type: !269)
!293 = !DILocation(line: 26, column: 1, scope: !289)
!294 = !DILocalVariable(name: "ctx", arg: 2, scope: !289, file: !58, line: 26, type: !16)
!295 = !DILocation(line: 26, column: 1, scope: !296)
!296 = distinct !DILexicalBlock(scope: !289, file: !58, line: 26, column: 1)
!297 = !DILocation(line: 26, column: 1, scope: !298)
!298 = distinct !DILexicalBlock(scope: !296, file: !58, line: 26, column: 1)
!299 = !DILocation(line: 26, column: 1, scope: !300)
!300 = distinct !DILexicalBlock(scope: !296, file: !58, line: 26, column: 1)
!301 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !302, file: !302, line: 201, type: !303, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!302 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!303 = !DISubroutineType(types: !304)
!304 = !{!11, !305}
!305 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!306 = !DILocalVariable(name: "a", arg: 1, scope: !301, file: !302, line: 201, type: !305)
!307 = !DILocation(line: 201, column: 33, scope: !301)
!308 = !DILocation(line: 203, column: 5, scope: !301)
!309 = !{i64 2147939934}
!310 = !DILocalVariable(name: "tmp", scope: !301, file: !302, line: 204, type: !11)
!311 = !DILocation(line: 204, column: 15, scope: !301)
!312 = !DILocation(line: 205, column: 10, scope: !301)
!313 = !DILocation(line: 205, column: 13, scope: !301)
!314 = !DILocation(line: 204, column: 32, scope: !301)
!315 = !DILocation(line: 206, column: 5, scope: !301)
!316 = !{i64 2147939980}
!317 = !DILocation(line: 207, column: 12, scope: !301)
!318 = !DILocation(line: 207, column: 5, scope: !301)
!319 = distinct !DISubprogram(name: "mcslock_acquire", scope: !18, file: !18, line: 89, type: !320, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!320 = !DISubroutineType(types: !321)
!321 = !{null, !322, !16}
!322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!323 = !DILocalVariable(name: "l", arg: 1, scope: !319, file: !18, line: 89, type: !322)
!324 = !DILocation(line: 89, column: 28, scope: !319)
!325 = !DILocalVariable(name: "node", arg: 2, scope: !319, file: !18, line: 89, type: !16)
!326 = !DILocation(line: 89, column: 43, scope: !319)
!327 = !DILocalVariable(name: "pred", scope: !319, file: !18, line: 91, type: !16)
!328 = !DILocation(line: 91, column: 17, scope: !319)
!329 = !DILocation(line: 93, column: 27, scope: !319)
!330 = !DILocation(line: 93, column: 33, scope: !319)
!331 = !DILocation(line: 93, column: 5, scope: !319)
!332 = !DILocation(line: 94, column: 26, scope: !319)
!333 = !DILocation(line: 94, column: 32, scope: !319)
!334 = !DILocation(line: 94, column: 5, scope: !319)
!335 = !DILocation(line: 96, column: 43, scope: !319)
!336 = !DILocation(line: 96, column: 46, scope: !319)
!337 = !DILocation(line: 96, column: 52, scope: !319)
!338 = !DILocation(line: 96, column: 26, scope: !319)
!339 = !DILocation(line: 96, column: 10, scope: !319)
!340 = !DILocation(line: 97, column: 9, scope: !341)
!341 = distinct !DILexicalBlock(scope: !319, file: !18, line: 97, column: 9)
!342 = !DILocation(line: 97, column: 9, scope: !319)
!343 = !DILocation(line: 98, column: 31, scope: !344)
!344 = distinct !DILexicalBlock(scope: !341, file: !18, line: 97, column: 15)
!345 = !DILocation(line: 98, column: 37, scope: !344)
!346 = !DILocation(line: 98, column: 43, scope: !344)
!347 = !DILocation(line: 98, column: 9, scope: !344)
!348 = !DILocation(line: 99, column: 33, scope: !344)
!349 = !DILocation(line: 99, column: 39, scope: !344)
!350 = !DILocation(line: 99, column: 9, scope: !344)
!351 = !DILocation(line: 100, column: 5, scope: !344)
!352 = !DILocation(line: 101, column: 1, scope: !319)
!353 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !302, file: !302, line: 459, type: !354, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!354 = !DISubroutineType(types: !355)
!355 = !{null, !305, !11}
!356 = !DILocalVariable(name: "a", arg: 1, scope: !353, file: !302, line: 459, type: !305)
!357 = !DILocation(line: 459, column: 34, scope: !353)
!358 = !DILocalVariable(name: "v", arg: 2, scope: !353, file: !302, line: 459, type: !11)
!359 = !DILocation(line: 459, column: 47, scope: !353)
!360 = !DILocation(line: 461, column: 5, scope: !353)
!361 = !{i64 2147941446}
!362 = !DILocation(line: 462, column: 23, scope: !353)
!363 = !DILocation(line: 462, column: 26, scope: !353)
!364 = !DILocation(line: 462, column: 30, scope: !353)
!365 = !DILocation(line: 462, column: 5, scope: !353)
!366 = !DILocation(line: 463, column: 5, scope: !353)
!367 = !{i64 2147941492}
!368 = !DILocation(line: 464, column: 1, scope: !353)
!369 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !302, file: !302, line: 576, type: !370, scopeLine: 577, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!370 = !DISubroutineType(types: !371)
!371 = !{null, !372, !5}
!372 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!373 = !DILocalVariable(name: "a", arg: 1, scope: !369, file: !302, line: 576, type: !372)
!374 = !DILocation(line: 576, column: 36, scope: !369)
!375 = !DILocalVariable(name: "v", arg: 2, scope: !369, file: !302, line: 576, type: !5)
!376 = !DILocation(line: 576, column: 45, scope: !369)
!377 = !DILocation(line: 578, column: 5, scope: !369)
!378 = !{i64 2147942202}
!379 = !DILocation(line: 579, column: 23, scope: !369)
!380 = !DILocation(line: 579, column: 26, scope: !369)
!381 = !DILocation(line: 579, column: 30, scope: !369)
!382 = !DILocation(line: 579, column: 5, scope: !369)
!383 = !DILocation(line: 580, column: 5, scope: !369)
!384 = !{i64 2147942248}
!385 = !DILocation(line: 581, column: 1, scope: !369)
!386 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !302, file: !302, line: 893, type: !387, scopeLine: 894, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!387 = !DISubroutineType(types: !388)
!388 = !{!5, !372, !5}
!389 = !DILocalVariable(name: "a", arg: 1, scope: !386, file: !302, line: 893, type: !372)
!390 = !DILocation(line: 893, column: 31, scope: !386)
!391 = !DILocalVariable(name: "v", arg: 2, scope: !386, file: !302, line: 893, type: !5)
!392 = !DILocation(line: 893, column: 40, scope: !386)
!393 = !DILocation(line: 895, column: 5, scope: !386)
!394 = !{i64 2147943966}
!395 = !DILocalVariable(name: "tmp", scope: !386, file: !302, line: 896, type: !5)
!396 = !DILocation(line: 896, column: 11, scope: !386)
!397 = !DILocation(line: 897, column: 10, scope: !386)
!398 = !DILocation(line: 897, column: 13, scope: !386)
!399 = !DILocation(line: 897, column: 25, scope: !386)
!400 = !DILocation(line: 896, column: 25, scope: !386)
!401 = !DILocation(line: 898, column: 5, scope: !386)
!402 = !{i64 2147944012}
!403 = !DILocation(line: 899, column: 12, scope: !386)
!404 = !DILocation(line: 899, column: 5, scope: !386)
!405 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !302, file: !302, line: 563, type: !370, scopeLine: 564, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!406 = !DILocalVariable(name: "a", arg: 1, scope: !405, file: !302, line: 563, type: !372)
!407 = !DILocation(line: 563, column: 36, scope: !405)
!408 = !DILocalVariable(name: "v", arg: 2, scope: !405, file: !302, line: 563, type: !5)
!409 = !DILocation(line: 563, column: 45, scope: !405)
!410 = !DILocation(line: 565, column: 5, scope: !405)
!411 = !{i64 2147942118}
!412 = !DILocation(line: 566, column: 23, scope: !405)
!413 = !DILocation(line: 566, column: 26, scope: !405)
!414 = !DILocation(line: 566, column: 30, scope: !405)
!415 = !DILocation(line: 566, column: 5, scope: !405)
!416 = !DILocation(line: 567, column: 5, scope: !405)
!417 = !{i64 2147942164}
!418 = !DILocation(line: 568, column: 1, scope: !405)
!419 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !420, file: !420, line: 4390, type: !421, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!420 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!421 = !DISubroutineType(types: !422)
!422 = !{!11, !305, !11}
!423 = !DILocalVariable(name: "a", arg: 1, scope: !419, file: !420, line: 4390, type: !305)
!424 = !DILocation(line: 4390, column: 37, scope: !419)
!425 = !DILocalVariable(name: "c", arg: 2, scope: !419, file: !420, line: 4390, type: !11)
!426 = !DILocation(line: 4390, column: 50, scope: !419)
!427 = !DILocalVariable(name: "ret", scope: !419, file: !420, line: 4392, type: !11)
!428 = !DILocation(line: 4392, column: 15, scope: !419)
!429 = !DILocation(line: 4392, column: 21, scope: !419)
!430 = !DILocalVariable(name: "o", scope: !419, file: !420, line: 4393, type: !11)
!431 = !DILocation(line: 4393, column: 15, scope: !419)
!432 = !DILocation(line: 4394, column: 5, scope: !433)
!433 = distinct !DILexicalBlock(scope: !419, file: !420, line: 4394, column: 5)
!434 = !DILocation(line: 4394, column: 5, scope: !435)
!435 = distinct !DILexicalBlock(scope: !433, file: !420, line: 4394, column: 5)
!436 = !DILocation(line: 4395, column: 9, scope: !437)
!437 = distinct !DILexicalBlock(scope: !435, file: !420, line: 4394, column: 52)
!438 = !DILocation(line: 4395, column: 9, scope: !439)
!439 = distinct !DILexicalBlock(scope: !437, file: !420, line: 4395, column: 9)
!440 = !DILocation(line: 4396, column: 15, scope: !437)
!441 = !DILocation(line: 4396, column: 13, scope: !437)
!442 = !DILocation(line: 4397, column: 5, scope: !437)
!443 = distinct !{!443, !432, !444, !157}
!444 = !DILocation(line: 4397, column: 5, scope: !433)
!445 = !DILocation(line: 4398, column: 12, scope: !419)
!446 = !DILocation(line: 4398, column: 5, scope: !419)
!447 = distinct !DISubprogram(name: "verification_loop_begin", scope: !181, file: !181, line: 28, type: !104, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!448 = !DILocation(line: 31, column: 1, scope: !447)
!449 = distinct !DISubprogram(name: "verification_spin_start", scope: !181, file: !181, line: 33, type: !104, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!450 = !DILocation(line: 36, column: 1, scope: !449)
!451 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !302, file: !302, line: 186, type: !303, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!452 = !DILocalVariable(name: "a", arg: 1, scope: !451, file: !302, line: 186, type: !305)
!453 = !DILocation(line: 186, column: 33, scope: !451)
!454 = !DILocation(line: 188, column: 5, scope: !451)
!455 = !{i64 2147939850}
!456 = !DILocalVariable(name: "tmp", scope: !451, file: !302, line: 189, type: !11)
!457 = !DILocation(line: 189, column: 15, scope: !451)
!458 = !DILocation(line: 190, column: 10, scope: !451)
!459 = !DILocation(line: 190, column: 13, scope: !451)
!460 = !DILocation(line: 189, column: 32, scope: !451)
!461 = !DILocation(line: 191, column: 5, scope: !451)
!462 = !{i64 2147939896}
!463 = !DILocation(line: 192, column: 12, scope: !451)
!464 = !DILocation(line: 192, column: 5, scope: !451)
!465 = distinct !DISubprogram(name: "verification_spin_end", scope: !181, file: !181, line: 38, type: !466, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!466 = !DISubroutineType(types: !467)
!467 = !{null, !128}
!468 = !DILocalVariable(name: "v", arg: 1, scope: !465, file: !181, line: 38, type: !128)
!469 = !DILocation(line: 38, column: 27, scope: !465)
!470 = !DILocation(line: 41, column: 1, scope: !465)
!471 = distinct !DISubprogram(name: "mcslock_release", scope: !18, file: !18, line: 110, type: !320, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!472 = !DILocalVariable(name: "l", arg: 1, scope: !471, file: !18, line: 110, type: !322)
!473 = !DILocation(line: 110, column: 28, scope: !471)
!474 = !DILocalVariable(name: "node", arg: 2, scope: !471, file: !18, line: 110, type: !16)
!475 = !DILocation(line: 110, column: 43, scope: !471)
!476 = !DILocalVariable(name: "next", scope: !471, file: !18, line: 112, type: !16)
!477 = !DILocation(line: 112, column: 17, scope: !471)
!478 = !DILocation(line: 114, column: 30, scope: !479)
!479 = distinct !DILexicalBlock(scope: !471, file: !18, line: 114, column: 9)
!480 = !DILocation(line: 114, column: 36, scope: !479)
!481 = !DILocation(line: 114, column: 9, scope: !479)
!482 = !DILocation(line: 114, column: 42, scope: !479)
!483 = !DILocation(line: 114, column: 9, scope: !471)
!484 = !DILocation(line: 115, column: 54, scope: !485)
!485 = distinct !DILexicalBlock(scope: !479, file: !18, line: 114, column: 51)
!486 = !DILocation(line: 115, column: 57, scope: !485)
!487 = !DILocation(line: 115, column: 63, scope: !485)
!488 = !DILocation(line: 115, column: 30, scope: !485)
!489 = !DILocation(line: 115, column: 14, scope: !485)
!490 = !DILocation(line: 116, column: 13, scope: !491)
!491 = distinct !DILexicalBlock(scope: !485, file: !18, line: 116, column: 13)
!492 = !DILocation(line: 116, column: 21, scope: !491)
!493 = !DILocation(line: 116, column: 18, scope: !491)
!494 = !DILocation(line: 116, column: 13, scope: !485)
!495 = !DILocation(line: 117, column: 13, scope: !496)
!496 = distinct !DILexicalBlock(scope: !491, file: !18, line: 116, column: 27)
!497 = !DILocation(line: 119, column: 35, scope: !485)
!498 = !DILocation(line: 119, column: 41, scope: !485)
!499 = !DILocation(line: 119, column: 9, scope: !485)
!500 = !DILocation(line: 120, column: 5, scope: !485)
!501 = !DILocation(line: 121, column: 47, scope: !471)
!502 = !DILocation(line: 121, column: 53, scope: !471)
!503 = !DILocation(line: 121, column: 26, scope: !471)
!504 = !DILocation(line: 121, column: 10, scope: !471)
!505 = !DILocation(line: 122, column: 26, scope: !471)
!506 = !DILocation(line: 122, column: 32, scope: !471)
!507 = !DILocation(line: 122, column: 5, scope: !471)
!508 = !DILocation(line: 123, column: 1, scope: !471)
!509 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !302, file: !302, line: 336, type: !510, scopeLine: 337, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!510 = !DISubroutineType(types: !511)
!511 = !{!5, !372}
!512 = !DILocalVariable(name: "a", arg: 1, scope: !509, file: !302, line: 336, type: !372)
!513 = !DILocation(line: 336, column: 35, scope: !509)
!514 = !DILocation(line: 338, column: 5, scope: !509)
!515 = !{i64 2147940690}
!516 = !DILocalVariable(name: "tmp", scope: !509, file: !302, line: 339, type: !5)
!517 = !DILocation(line: 339, column: 11, scope: !509)
!518 = !DILocation(line: 340, column: 10, scope: !509)
!519 = !DILocation(line: 340, column: 13, scope: !509)
!520 = !DILocation(line: 339, column: 25, scope: !509)
!521 = !DILocation(line: 341, column: 5, scope: !509)
!522 = !{i64 2147940736}
!523 = !DILocation(line: 342, column: 12, scope: !509)
!524 = !DILocation(line: 342, column: 5, scope: !509)
!525 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !302, file: !302, line: 1331, type: !526, scopeLine: 1332, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!526 = !DISubroutineType(types: !527)
!527 = !{!5, !372, !5, !5}
!528 = !DILocalVariable(name: "a", arg: 1, scope: !525, file: !302, line: 1331, type: !372)
!529 = !DILocation(line: 1331, column: 38, scope: !525)
!530 = !DILocalVariable(name: "e", arg: 2, scope: !525, file: !302, line: 1331, type: !5)
!531 = !DILocation(line: 1331, column: 47, scope: !525)
!532 = !DILocalVariable(name: "v", arg: 3, scope: !525, file: !302, line: 1331, type: !5)
!533 = !DILocation(line: 1331, column: 56, scope: !525)
!534 = !DILocalVariable(name: "exp", scope: !525, file: !302, line: 1333, type: !5)
!535 = !DILocation(line: 1333, column: 11, scope: !525)
!536 = !DILocation(line: 1333, column: 25, scope: !525)
!537 = !DILocation(line: 1334, column: 5, scope: !525)
!538 = !{i64 2147946326}
!539 = !DILocation(line: 1335, column: 34, scope: !525)
!540 = !DILocation(line: 1335, column: 37, scope: !525)
!541 = !DILocation(line: 1335, column: 55, scope: !525)
!542 = !DILocation(line: 1335, column: 5, scope: !525)
!543 = !DILocation(line: 1338, column: 5, scope: !525)
!544 = !{i64 2147946380}
!545 = !DILocation(line: 1339, column: 12, scope: !525)
!546 = !DILocation(line: 1339, column: 5, scope: !525)
!547 = distinct !DISubprogram(name: "vatomicptr_await_neq_rlx", scope: !420, file: !420, line: 4358, type: !387, scopeLine: 4359, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!548 = !DILocalVariable(name: "a", arg: 1, scope: !547, file: !420, line: 4358, type: !372)
!549 = !DILocation(line: 4358, column: 40, scope: !547)
!550 = !DILocalVariable(name: "c", arg: 2, scope: !547, file: !420, line: 4358, type: !5)
!551 = !DILocation(line: 4358, column: 49, scope: !547)
!552 = !DILocalVariable(name: "cur", scope: !547, file: !420, line: 4360, type: !5)
!553 = !DILocation(line: 4360, column: 11, scope: !547)
!554 = !DILocation(line: 4361, column: 5, scope: !555)
!555 = distinct !DILexicalBlock(scope: !547, file: !420, line: 4361, column: 5)
!556 = !DILocation(line: 4361, column: 5, scope: !557)
!557 = distinct !DILexicalBlock(scope: !555, file: !420, line: 4361, column: 5)
!558 = !DILocation(line: 4362, column: 9, scope: !559)
!559 = distinct !DILexicalBlock(scope: !557, file: !420, line: 4361, column: 60)
!560 = !DILocation(line: 4362, column: 9, scope: !561)
!561 = distinct !DILexicalBlock(scope: !559, file: !420, line: 4362, column: 9)
!562 = !DILocation(line: 4363, column: 5, scope: !559)
!563 = distinct !{!563, !554, !564, !157}
!564 = !DILocation(line: 4363, column: 5, scope: !555)
!565 = !DILocation(line: 4364, column: 12, scope: !547)
!566 = !DILocation(line: 4364, column: 5, scope: !547)
!567 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !302, file: !302, line: 321, type: !510, scopeLine: 322, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!568 = !DILocalVariable(name: "a", arg: 1, scope: !567, file: !302, line: 321, type: !372)
!569 = !DILocation(line: 321, column: 35, scope: !567)
!570 = !DILocation(line: 323, column: 5, scope: !567)
!571 = !{i64 2147940606}
!572 = !DILocalVariable(name: "tmp", scope: !567, file: !302, line: 324, type: !5)
!573 = !DILocation(line: 324, column: 11, scope: !567)
!574 = !DILocation(line: 325, column: 10, scope: !567)
!575 = !DILocation(line: 325, column: 13, scope: !567)
!576 = !DILocation(line: 324, column: 25, scope: !567)
!577 = !DILocation(line: 326, column: 5, scope: !567)
!578 = !{i64 2147940652}
!579 = !DILocation(line: 327, column: 12, scope: !567)
!580 = !DILocation(line: 327, column: 5, scope: !567)
!581 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !302, file: !302, line: 446, type: !354, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !129)
!582 = !DILocalVariable(name: "a", arg: 1, scope: !581, file: !302, line: 446, type: !305)
!583 = !DILocation(line: 446, column: 34, scope: !581)
!584 = !DILocalVariable(name: "v", arg: 2, scope: !581, file: !302, line: 446, type: !11)
!585 = !DILocation(line: 446, column: 47, scope: !581)
!586 = !DILocation(line: 448, column: 5, scope: !581)
!587 = !{i64 2147941362}
!588 = !DILocation(line: 449, column: 23, scope: !581)
!589 = !DILocation(line: 449, column: 26, scope: !581)
!590 = !DILocation(line: 449, column: 30, scope: !581)
!591 = !DILocation(line: 449, column: 5, scope: !581)
!592 = !DILocation(line: 450, column: 5, scope: !581)
!593 = !{i64 2147941408}
!594 = !DILocation(line: 451, column: 1, scope: !581)
