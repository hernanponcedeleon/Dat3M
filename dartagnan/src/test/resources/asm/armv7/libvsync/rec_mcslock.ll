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
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !40
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !45
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 1)\00", align 1, !dbg !49
@lock = dso_local global %struct.rec_mcslock_s { %struct.mcslock_s zeroinitializer, %struct.vatomic32_s { i32 -1 }, i32 0 }, align 4, !dbg !54
@nodes = dso_local global [3 x %struct.mcs_node_s] zeroinitializer, align 4, !dbg !68
@.str.3 = private unnamed_addr constant [23 x i8] c"this value is reserved\00", align 1, !dbg !75
@.str.4 = private unnamed_addr constant [48 x i8] c"id != (4294967295U) && \22this value is reserved\22\00", align 1, !dbg !80
@.str.5 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/include/vsync/spinlock/rec_mcslock.h\00", align 1, !dbg !85
@__PRETTY_FUNCTION__.rec_mcslock_acquire = private unnamed_addr constant [67 x i8] c"void rec_mcslock_acquire(rec_mcslock_t *, vuint32_t, mcs_node_t *)\00", align 1, !dbg !87

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !100 {
  ret void, !dbg !103
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !104 {
  ret void, !dbg !105
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !106 {
  ret void, !dbg !107
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !108 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !109
  %2 = add i32 %1, 1, !dbg !109
  store i32 %2, ptr @g_cs_x, align 4, !dbg !109
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !110
  %4 = add i32 %3, 1, !dbg !110
  store i32 %4, ptr @g_cs_y, align 4, !dbg !110
  ret void, !dbg !111
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !112 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !113
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !113
  %3 = icmp eq i32 %1, %2, !dbg !113
  br i1 %3, label %4, label %5, !dbg !116

4:                                                ; preds = %0
  br label %6, !dbg !116

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !113
  unreachable, !dbg !113

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !117
  %8 = icmp eq i32 %7, 4, !dbg !117
  br i1 %8, label %9, label %10, !dbg !120

9:                                                ; preds = %6
  br label %11, !dbg !120

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !117
  unreachable, !dbg !117

11:                                               ; preds = %9
  ret void, !dbg !121
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !122 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !127, !DIExpression(), !132)
  call void @init(), !dbg !133
    #dbg_declare(ptr %3, !134, !DIExpression(), !136)
  store i32 0, ptr %3, align 4, !dbg !136
  br label %5, !dbg !137

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !138
  %7 = icmp ult i32 %6, 3, !dbg !140
  br i1 %7, label %8, label %17, !dbg !141

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !142
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !144
  %11 = load i32, ptr %3, align 4, !dbg !145
  %12 = inttoptr i32 %11 to ptr, !dbg !146
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !147
  br label %14, !dbg !148

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !149
  %16 = add i32 %15, 1, !dbg !149
  store i32 %16, ptr %3, align 4, !dbg !149
  br label %5, !dbg !150, !llvm.loop !151

17:                                               ; preds = %5
  call void @post(), !dbg !154
    #dbg_declare(ptr %4, !155, !DIExpression(), !157)
  store i32 0, ptr %4, align 4, !dbg !157
  br label %18, !dbg !158

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !159
  %20 = icmp ult i32 %19, 3, !dbg !161
  br i1 %20, label %21, label %29, !dbg !162

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !163
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !165
  %24 = load i32, ptr %23, align 4, !dbg !165
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !166
  br label %26, !dbg !167

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !168
  %28 = add i32 %27, 1, !dbg !168
  store i32 %28, ptr %4, align 4, !dbg !168
  br label %18, !dbg !169, !llvm.loop !170

29:                                               ; preds = %18
  call void @check(), !dbg !172
  call void @fini(), !dbg !173
  ret i32 0, !dbg !174
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !175 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !178, !DIExpression(), !179)
    #dbg_declare(ptr %3, !180, !DIExpression(), !181)
  %7 = load ptr, ptr %2, align 4, !dbg !182
  %8 = ptrtoint ptr %7 to i32, !dbg !183
  store i32 %8, ptr %3, align 4, !dbg !181
    #dbg_declare(ptr %4, !184, !DIExpression(), !186)
  store i32 0, ptr %4, align 4, !dbg !186
  br label %9, !dbg !187

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !188
  %11 = icmp eq i32 %10, 0, !dbg !190
  br i1 %11, label %21, label %12, !dbg !191

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !192
  %14 = icmp eq i32 %13, 1, !dbg !192
  br i1 %14, label %15, label %19, !dbg !192

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !192
  %17 = add i32 %16, 1, !dbg !192
  %18 = icmp ult i32 %17, 1, !dbg !192
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !193
  br label %21, !dbg !191

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !194

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !195, !DIExpression(), !198)
  store i32 0, ptr %5, align 4, !dbg !198
  br label %24, !dbg !199

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !200
  %26 = icmp eq i32 %25, 0, !dbg !202
  br i1 %26, label %36, label %27, !dbg !203

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !204
  %29 = icmp eq i32 %28, 1, !dbg !204
  br i1 %29, label %30, label %34, !dbg !204

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !204
  %32 = add i32 %31, 1, !dbg !204
  %33 = icmp ult i32 %32, 2, !dbg !204
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !205
  br label %36, !dbg !203

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !206

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !207
  call void @acquire(i32 noundef %39), !dbg !209
  call void @cs(), !dbg !210
  br label %40, !dbg !211

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !212
  %42 = add nsw i32 %41, 1, !dbg !212
  store i32 %42, ptr %5, align 4, !dbg !212
  br label %24, !dbg !213, !llvm.loop !214

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !216, !DIExpression(), !218)
  store i32 0, ptr %6, align 4, !dbg !218
  br label %44, !dbg !219

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !220
  %46 = icmp eq i32 %45, 0, !dbg !222
  br i1 %46, label %56, label %47, !dbg !223

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !224
  %49 = icmp eq i32 %48, 1, !dbg !224
  br i1 %49, label %50, label %54, !dbg !224

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !224
  %52 = add i32 %51, 1, !dbg !224
  %53 = icmp ult i32 %52, 2, !dbg !224
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !225
  br label %56, !dbg !223

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !226

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !227
  call void @release(i32 noundef %59), !dbg !229
  br label %60, !dbg !230

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !231
  %62 = add nsw i32 %61, 1, !dbg !231
  store i32 %62, ptr %6, align 4, !dbg !231
  br label %44, !dbg !232, !llvm.loop !233

63:                                               ; preds = %56
  br label %64, !dbg !235

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !236
  %66 = add nsw i32 %65, 1, !dbg !236
  store i32 %66, ptr %4, align 4, !dbg !236
  br label %9, !dbg !237, !llvm.loop !238

67:                                               ; preds = %21
  ret ptr null, !dbg !240
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !241 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !244, !DIExpression(), !245)
  %3 = load i32, ptr %2, align 4, !dbg !246
  %4 = load i32, ptr %2, align 4, !dbg !247
  %5 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i32 0, i32 %4, !dbg !248
  call void @rec_mcslock_acquire(ptr noundef @lock, i32 noundef %3, ptr noundef %5), !dbg !249
  ret void, !dbg !250
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_mcslock_acquire(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 !dbg !251 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !255, !DIExpression(), !256)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !257, !DIExpression(), !256)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !258, !DIExpression(), !256)
  %7 = load i32, ptr %5, align 4, !dbg !259
  %8 = icmp ne i32 %7, -1, !dbg !259
  br i1 %8, label %9, label %11, !dbg !259

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !262

10:                                               ; preds = %9
  br label %12, !dbg !262

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.5, i32 noundef 78, ptr noundef @__PRETTY_FUNCTION__.rec_mcslock_acquire) #4, !dbg !259
  unreachable, !dbg !259

12:                                               ; preds = %10
  %13 = load ptr, ptr %4, align 4, !dbg !263
  %14 = getelementptr inbounds %struct.rec_mcslock_s, ptr %13, i32 0, i32 1, !dbg !263
  %15 = call i32 @vatomic32_read_rlx(ptr noundef %14), !dbg !263
  %16 = load i32, ptr %5, align 4, !dbg !263
  %17 = icmp eq i32 %15, %16, !dbg !263
  br i1 %17, label %18, label %23, !dbg !256

18:                                               ; preds = %12
  %19 = load ptr, ptr %4, align 4, !dbg !265
  %20 = getelementptr inbounds %struct.rec_mcslock_s, ptr %19, i32 0, i32 2, !dbg !265
  %21 = load i32, ptr %20, align 4, !dbg !265
  %22 = add i32 %21, 1, !dbg !265
  store i32 %22, ptr %20, align 4, !dbg !265
  br label %30, !dbg !265

23:                                               ; preds = %12
  %24 = load ptr, ptr %4, align 4, !dbg !256
  %25 = getelementptr inbounds %struct.rec_mcslock_s, ptr %24, i32 0, i32 0, !dbg !256
  %26 = load ptr, ptr %6, align 4, !dbg !256
  call void @mcslock_acquire(ptr noundef %25, ptr noundef %26), !dbg !256
  %27 = load ptr, ptr %4, align 4, !dbg !256
  %28 = getelementptr inbounds %struct.rec_mcslock_s, ptr %27, i32 0, i32 1, !dbg !256
  %29 = load i32, ptr %5, align 4, !dbg !256
  call void @vatomic32_write_rlx(ptr noundef %28, i32 noundef %29), !dbg !256
  br label %30, !dbg !256

30:                                               ; preds = %23, %18
  ret void, !dbg !256
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !267 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !268, !DIExpression(), !269)
  %3 = load i32, ptr %2, align 4, !dbg !270
  %4 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i32 0, i32 %3, !dbg !271
  call void @rec_mcslock_release(ptr noundef @lock, ptr noundef %4), !dbg !272
  ret void, !dbg !273
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !274 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !277, !DIExpression(), !278)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !279, !DIExpression(), !278)
  %5 = load ptr, ptr %3, align 4, !dbg !280
  %6 = getelementptr inbounds %struct.rec_mcslock_s, ptr %5, i32 0, i32 2, !dbg !280
  %7 = load i32, ptr %6, align 4, !dbg !280
  %8 = icmp eq i32 %7, 0, !dbg !280
  br i1 %8, label %9, label %15, !dbg !278

9:                                                ; preds = %2
  %10 = load ptr, ptr %3, align 4, !dbg !282
  %11 = getelementptr inbounds %struct.rec_mcslock_s, ptr %10, i32 0, i32 1, !dbg !282
  call void @vatomic32_write_rlx(ptr noundef %11, i32 noundef -1), !dbg !282
  %12 = load ptr, ptr %3, align 4, !dbg !282
  %13 = getelementptr inbounds %struct.rec_mcslock_s, ptr %12, i32 0, i32 0, !dbg !282
  %14 = load ptr, ptr %4, align 4, !dbg !282
  call void @mcslock_release(ptr noundef %13, ptr noundef %14), !dbg !282
  br label %20, !dbg !282

15:                                               ; preds = %2
  %16 = load ptr, ptr %3, align 4, !dbg !284
  %17 = getelementptr inbounds %struct.rec_mcslock_s, ptr %16, i32 0, i32 2, !dbg !284
  %18 = load i32, ptr %17, align 4, !dbg !284
  %19 = add i32 %18, -1, !dbg !284
  store i32 %19, ptr %17, align 4, !dbg !284
  br label %20

20:                                               ; preds = %15, %9
  ret void, !dbg !278
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !286 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !292, !DIExpression(), !293)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !294, !srcloc !295
    #dbg_declare(ptr %3, !296, !DIExpression(), !297)
  %5 = load ptr, ptr %2, align 4, !dbg !298
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !299
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !300
  store i32 %7, ptr %4, align 4, !dbg !300
  %8 = load i32, ptr %4, align 4, !dbg !300
  store i32 %8, ptr %3, align 4, !dbg !297
  call void asm sideeffect "", "~{memory}"() #5, !dbg !301, !srcloc !302
  %9 = load i32, ptr %3, align 4, !dbg !303
  ret i32 %9, !dbg !304
}

; Function Attrs: noinline nounwind optnone
define internal void @mcslock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !305 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !309, !DIExpression(), !310)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !311, !DIExpression(), !312)
    #dbg_declare(ptr %5, !313, !DIExpression(), !314)
  %6 = load ptr, ptr %4, align 4, !dbg !315
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !316
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !317
  %8 = load ptr, ptr %4, align 4, !dbg !318
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !319
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !320
  %10 = load ptr, ptr %3, align 4, !dbg !321
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !322
  %12 = load ptr, ptr %4, align 4, !dbg !323
  %13 = call ptr @vatomicptr_xchg(ptr noundef %11, ptr noundef %12), !dbg !324
  store ptr %13, ptr %5, align 4, !dbg !325
  %14 = load ptr, ptr %5, align 4, !dbg !326
  %15 = icmp ne ptr %14, null, !dbg !326
  br i1 %15, label %16, label %23, !dbg !328

16:                                               ; preds = %2
  %17 = load ptr, ptr %5, align 4, !dbg !329
  %18 = getelementptr inbounds %struct.mcs_node_s, ptr %17, i32 0, i32 0, !dbg !331
  %19 = load ptr, ptr %4, align 4, !dbg !332
  call void @vatomicptr_write_rel(ptr noundef %18, ptr noundef %19), !dbg !333
  %20 = load ptr, ptr %4, align 4, !dbg !334
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 1, !dbg !335
  %22 = call i32 @vatomic32_await_eq_acq(ptr noundef %21, i32 noundef 0), !dbg !336
  br label %23, !dbg !337

23:                                               ; preds = %16, %2
  ret void, !dbg !338
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !339 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !343, !DIExpression(), !344)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !345, !DIExpression(), !346)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !347, !srcloc !348
  %6 = load ptr, ptr %3, align 4, !dbg !349
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !350
  %8 = load i32, ptr %4, align 4, !dbg !351
  store i32 %8, ptr %5, align 4, !dbg !352
  %9 = load i32, ptr %5, align 4, !dbg !352
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !352
  call void asm sideeffect "", "~{memory}"() #5, !dbg !353, !srcloc !354
  ret void, !dbg !355
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !356 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !360, !DIExpression(), !361)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !362, !DIExpression(), !363)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !364, !srcloc !365
  %6 = load ptr, ptr %3, align 4, !dbg !366
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !367
  %8 = load ptr, ptr %4, align 4, !dbg !368
  store ptr %8, ptr %5, align 4, !dbg !369
  %9 = load i32, ptr %5, align 4, !dbg !369
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !369
  call void asm sideeffect "", "~{memory}"() #5, !dbg !370, !srcloc !371
  ret void, !dbg !372
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !373 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !376, !DIExpression(), !377)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !378, !DIExpression(), !379)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !380, !srcloc !381
    #dbg_declare(ptr %5, !382, !DIExpression(), !383)
  %8 = load ptr, ptr %3, align 4, !dbg !384
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !385
  %10 = load ptr, ptr %4, align 4, !dbg !386
  store ptr %10, ptr %6, align 4, !dbg !387
  %11 = load i32, ptr %6, align 4, !dbg !387
  %12 = atomicrmw xchg ptr %9, i32 %11 seq_cst, align 4, !dbg !387
  store i32 %12, ptr %7, align 4, !dbg !387
  %13 = load ptr, ptr %7, align 4, !dbg !387
  store ptr %13, ptr %5, align 4, !dbg !383
  call void asm sideeffect "", "~{memory}"() #5, !dbg !388, !srcloc !389
  %14 = load ptr, ptr %5, align 4, !dbg !390
  ret ptr %14, !dbg !391
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !392 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !393, !DIExpression(), !394)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !395, !DIExpression(), !396)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !397, !srcloc !398
  %6 = load ptr, ptr %3, align 4, !dbg !399
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !400
  %8 = load ptr, ptr %4, align 4, !dbg !401
  store ptr %8, ptr %5, align 4, !dbg !402
  %9 = load i32, ptr %5, align 4, !dbg !402
  store atomic i32 %9, ptr %7 release, align 4, !dbg !402
  call void asm sideeffect "", "~{memory}"() #5, !dbg !403, !srcloc !404
  ret void, !dbg !405
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !406 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !410, !DIExpression(), !411)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !412, !DIExpression(), !413)
    #dbg_declare(ptr %5, !414, !DIExpression(), !415)
  %8 = load i32, ptr %4, align 4, !dbg !416
  store i32 %8, ptr %5, align 4, !dbg !415
    #dbg_declare(ptr %6, !417, !DIExpression(), !418)
  store i32 0, ptr %6, align 4, !dbg !418
    #dbg_declare(ptr %7, !419, !DIExpression(), !421)
  store i32 0, ptr %7, align 4, !dbg !421
  br label %9, !dbg !421

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 4, !dbg !422
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !422
  store i32 %11, ptr %6, align 4, !dbg !422
  %12 = load i32, ptr %4, align 4, !dbg !422
  %13 = icmp ne i32 %11, %12, !dbg !422
  %14 = zext i1 %13 to i32, !dbg !422
  store i32 %14, ptr %7, align 4, !dbg !422
  %15 = load i32, ptr %7, align 4, !dbg !422
  %16 = icmp ne i32 %15, 0, !dbg !421
  br i1 %16, label %17, label %21, !dbg !421

17:                                               ; preds = %9
  br label %18, !dbg !424

18:                                               ; preds = %17
  br label %19, !dbg !426

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !428
  store i32 %20, ptr %5, align 4, !dbg !429
  br label %9, !dbg !422, !llvm.loop !430

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !432
  ret i32 %22, !dbg !433
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !434 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !435, !DIExpression(), !436)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !437, !srcloc !438
    #dbg_declare(ptr %3, !439, !DIExpression(), !440)
  %5 = load ptr, ptr %2, align 4, !dbg !441
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !442
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !443
  store i32 %7, ptr %4, align 4, !dbg !443
  %8 = load i32, ptr %4, align 4, !dbg !443
  store i32 %8, ptr %3, align 4, !dbg !440
  call void asm sideeffect "", "~{memory}"() #5, !dbg !444, !srcloc !445
  %9 = load i32, ptr %3, align 4, !dbg !446
  ret i32 %9, !dbg !447
}

; Function Attrs: noinline nounwind optnone
define internal void @mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !448 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !449, !DIExpression(), !450)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !451, !DIExpression(), !452)
    #dbg_declare(ptr %5, !453, !DIExpression(), !454)
  %6 = load ptr, ptr %4, align 4, !dbg !455
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !457
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !458
  %9 = icmp eq ptr %8, null, !dbg !459
  br i1 %9, label %10, label %23, !dbg !460

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 4, !dbg !461
  %12 = getelementptr inbounds %struct.mcslock_s, ptr %11, i32 0, i32 0, !dbg !463
  %13 = load ptr, ptr %4, align 4, !dbg !464
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !465
  store ptr %14, ptr %5, align 4, !dbg !466
  %15 = load ptr, ptr %5, align 4, !dbg !467
  %16 = load ptr, ptr %4, align 4, !dbg !469
  %17 = icmp eq ptr %15, %16, !dbg !470
  br i1 %17, label %18, label %19, !dbg !471

18:                                               ; preds = %10
  br label %29, !dbg !472

19:                                               ; preds = %10
  %20 = load ptr, ptr %4, align 4, !dbg !474
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 0, !dbg !475
  %22 = call ptr @vatomicptr_await_neq_rlx(ptr noundef %21, ptr noundef null), !dbg !476
  br label %23, !dbg !477

23:                                               ; preds = %19, %2
  %24 = load ptr, ptr %4, align 4, !dbg !478
  %25 = getelementptr inbounds %struct.mcs_node_s, ptr %24, i32 0, i32 0, !dbg !479
  %26 = call ptr @vatomicptr_read_acq(ptr noundef %25), !dbg !480
  store ptr %26, ptr %5, align 4, !dbg !481
  %27 = load ptr, ptr %5, align 4, !dbg !482
  %28 = getelementptr inbounds %struct.mcs_node_s, ptr %27, i32 0, i32 1, !dbg !483
  call void @vatomic32_write_rel(ptr noundef %28, i32 noundef 0), !dbg !484
  br label %29, !dbg !485

29:                                               ; preds = %23, %18
  ret void, !dbg !485
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !486 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !491, !DIExpression(), !492)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !493, !srcloc !494
    #dbg_declare(ptr %3, !495, !DIExpression(), !496)
  %5 = load ptr, ptr %2, align 4, !dbg !497
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !498
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !499
  store i32 %7, ptr %4, align 4, !dbg !499
  %8 = load ptr, ptr %4, align 4, !dbg !499
  store ptr %8, ptr %3, align 4, !dbg !496
  call void asm sideeffect "", "~{memory}"() #5, !dbg !500, !srcloc !501
  %9 = load ptr, ptr %3, align 4, !dbg !502
  ret ptr %9, !dbg !503
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !504 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !507, !DIExpression(), !508)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !509, !DIExpression(), !510)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !511, !DIExpression(), !512)
    #dbg_declare(ptr %7, !513, !DIExpression(), !514)
  %10 = load ptr, ptr %5, align 4, !dbg !515
  store ptr %10, ptr %7, align 4, !dbg !514
  call void asm sideeffect "", "~{memory}"() #5, !dbg !516, !srcloc !517
  %11 = load ptr, ptr %4, align 4, !dbg !518
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !519
  %13 = load ptr, ptr %6, align 4, !dbg !520
  store ptr %13, ptr %8, align 4, !dbg !521
  %14 = load i32, ptr %7, align 4, !dbg !521
  %15 = load i32, ptr %8, align 4, !dbg !521
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !521
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !521
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !521
  br i1 %18, label %20, label %19, !dbg !521

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !521
  br label %20, !dbg !521

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !521
  store i8 %21, ptr %9, align 1, !dbg !521
  %22 = load i8, ptr %9, align 1, !dbg !521
  %23 = trunc i8 %22 to i1, !dbg !521
  call void asm sideeffect "", "~{memory}"() #5, !dbg !522, !srcloc !523
  %24 = load ptr, ptr %7, align 4, !dbg !524
  ret ptr %24, !dbg !525
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_neq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !526 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !529, !DIExpression(), !530)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !531, !DIExpression(), !532)
    #dbg_declare(ptr %5, !533, !DIExpression(), !534)
  store ptr null, ptr %5, align 4, !dbg !534
    #dbg_declare(ptr %6, !535, !DIExpression(), !537)
  store i32 0, ptr %6, align 4, !dbg !537
  br label %7, !dbg !537

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 4, !dbg !538
  %9 = call ptr @vatomicptr_read_rlx(ptr noundef %8), !dbg !538
  store ptr %9, ptr %5, align 4, !dbg !538
  %10 = load ptr, ptr %5, align 4, !dbg !538
  %11 = load ptr, ptr %4, align 4, !dbg !538
  %12 = icmp eq ptr %10, %11, !dbg !538
  %13 = zext i1 %12 to i32, !dbg !538
  store i32 %13, ptr %6, align 4, !dbg !538
  %14 = load i32, ptr %6, align 4, !dbg !538
  %15 = icmp ne i32 %14, 0, !dbg !537
  br i1 %15, label %16, label %19, !dbg !537

16:                                               ; preds = %7
  br label %17, !dbg !540

17:                                               ; preds = %16
  br label %18, !dbg !542

18:                                               ; preds = %17
  br label %7, !dbg !538, !llvm.loop !544

19:                                               ; preds = %7
  %20 = load ptr, ptr %5, align 4, !dbg !546
  ret ptr %20, !dbg !547
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !548 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !549, !DIExpression(), !550)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !551, !srcloc !552
    #dbg_declare(ptr %3, !553, !DIExpression(), !554)
  %5 = load ptr, ptr %2, align 4, !dbg !555
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !556
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !557
  store i32 %7, ptr %4, align 4, !dbg !557
  %8 = load ptr, ptr %4, align 4, !dbg !557
  store ptr %8, ptr %3, align 4, !dbg !554
  call void asm sideeffect "", "~{memory}"() #5, !dbg !558, !srcloc !559
  %9 = load ptr, ptr %3, align 4, !dbg !560
  ret ptr %9, !dbg !561
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !562 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !563, !DIExpression(), !564)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !565, !DIExpression(), !566)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !567, !srcloc !568
  %6 = load ptr, ptr %3, align 4, !dbg !569
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !570
  %8 = load i32, ptr %4, align 4, !dbg !571
  store i32 %8, ptr %5, align 4, !dbg !572
  %9 = load i32, ptr %5, align 4, !dbg !572
  store atomic i32 %9, ptr %7 release, align 4, !dbg !572
  call void asm sideeffect "", "~{memory}"() #5, !dbg !573, !srcloc !574
  ret void, !dbg !575
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!92, !93, !94, !95, !96, !97, !98}
!llvm.ident = !{!99}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !35, line: 105, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !32, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rec_mcslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "47bd7180a7fa638ba7960340a481eece")
!4 = !{!5, !6, !11, !16}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !12)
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
!23 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !23, line: 43, size: 32, align: 32, elements: !25)
!25 = !{!26}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !24, file: !23, line: 44, baseType: !5, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !19, file: !18, line: 34, baseType: !28, size: 32, align: 32, offset: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !23, line: 35, baseType: !29)
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !23, line: 33, size: 32, align: 32, elements: !30)
!30 = !{!31}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !29, file: !23, line: 34, baseType: !11, size: 32)
!32 = !{!33, !40, !45, !49, !54, !68, !0, !73, !75, !80, !85, !87}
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
!56 = !DIFile(filename: "libvsync/test/spinlock/rec_mcslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "47bd7180a7fa638ba7960340a481eece")
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "rec_mcslock_t", file: !58, line: 76, baseType: !59)
!58 = !DIFile(filename: "libvsync/include/vsync/spinlock/rec_mcslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "bbdf13c89f7f9ef58783e7be9e852e2c")
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rec_mcslock_s", file: !58, line: 76, size: 96, elements: !60)
!60 = !{!61, !66, !67}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !59, file: !58, line: 76, baseType: !62, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcslock_t", file: !18, line: 40, baseType: !63)
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcslock_s", file: !18, line: 38, size: 32, elements: !64)
!64 = !{!65}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !63, file: !18, line: 39, baseType: !22, size: 32, align: 32)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !59, file: !58, line: 76, baseType: !28, size: 32, align: 32, offset: 32)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !59, file: !58, line: 76, baseType: !11, size: 32, offset: 64)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !56, line: 12, type: !70, isLocal: false, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 3)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !35, line: 106, type: !11, isLocal: true, isDefinition: true)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !58, line: 76, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 184, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 23)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !58, line: 76, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 384, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 48)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !58, line: 76, type: !42, isLocal: true, isDefinition: true)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !58, line: 76, type: !89, isLocal: true, isDefinition: true)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 536, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 67)
!92 = !{i32 7, !"Dwarf Version", i32 5}
!93 = !{i32 2, !"Debug Info Version", i32 3}
!94 = !{i32 1, !"wchar_size", i32 4}
!95 = !{i32 1, !"min_enum_size", i32 4}
!96 = !{i32 8, !"PIC Level", i32 2}
!97 = !{i32 7, !"PIE Level", i32 2}
!98 = !{i32 7, !"frame-pointer", i32 2}
!99 = !{!"Debian clang version 19.1.7 (3+b1)"}
!100 = distinct !DISubprogram(name: "init", scope: !35, file: !35, line: 73, type: !101, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!101 = !DISubroutineType(types: !102)
!102 = !{null}
!103 = !DILocation(line: 75, column: 1, scope: !100)
!104 = distinct !DISubprogram(name: "post", scope: !35, file: !35, line: 82, type: !101, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!105 = !DILocation(line: 84, column: 1, scope: !104)
!106 = distinct !DISubprogram(name: "fini", scope: !35, file: !35, line: 91, type: !101, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!107 = !DILocation(line: 93, column: 1, scope: !106)
!108 = distinct !DISubprogram(name: "cs", scope: !35, file: !35, line: 109, type: !101, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!109 = !DILocation(line: 111, column: 11, scope: !108)
!110 = !DILocation(line: 112, column: 11, scope: !108)
!111 = !DILocation(line: 113, column: 1, scope: !108)
!112 = distinct !DISubprogram(name: "check", scope: !35, file: !35, line: 115, type: !101, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!113 = !DILocation(line: 117, column: 5, scope: !114)
!114 = distinct !DILexicalBlock(scope: !115, file: !35, line: 117, column: 5)
!115 = distinct !DILexicalBlock(scope: !112, file: !35, line: 117, column: 5)
!116 = !DILocation(line: 117, column: 5, scope: !115)
!117 = !DILocation(line: 118, column: 5, scope: !118)
!118 = distinct !DILexicalBlock(scope: !119, file: !35, line: 118, column: 5)
!119 = distinct !DILexicalBlock(scope: !112, file: !35, line: 118, column: 5)
!120 = !DILocation(line: 118, column: 5, scope: !119)
!121 = !DILocation(line: 119, column: 1, scope: !112)
!122 = distinct !DISubprogram(name: "main", scope: !35, file: !35, line: 145, type: !123, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !126)
!123 = !DISubroutineType(types: !124)
!124 = !{!125}
!125 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!126 = !{}
!127 = !DILocalVariable(name: "t", scope: !122, file: !35, line: 147, type: !128)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 96, elements: !71)
!129 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !130, line: 27, baseType: !131)
!130 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!131 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!132 = !DILocation(line: 147, column: 15, scope: !122)
!133 = !DILocation(line: 154, column: 5, scope: !122)
!134 = !DILocalVariable(name: "i", scope: !135, file: !35, line: 156, type: !6)
!135 = distinct !DILexicalBlock(scope: !122, file: !35, line: 156, column: 5)
!136 = !DILocation(line: 156, column: 21, scope: !135)
!137 = !DILocation(line: 156, column: 10, scope: !135)
!138 = !DILocation(line: 156, column: 28, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !35, line: 156, column: 5)
!140 = !DILocation(line: 156, column: 30, scope: !139)
!141 = !DILocation(line: 156, column: 5, scope: !135)
!142 = !DILocation(line: 157, column: 33, scope: !143)
!143 = distinct !DILexicalBlock(scope: !139, file: !35, line: 156, column: 47)
!144 = !DILocation(line: 157, column: 31, scope: !143)
!145 = !DILocation(line: 157, column: 53, scope: !143)
!146 = !DILocation(line: 157, column: 45, scope: !143)
!147 = !DILocation(line: 157, column: 15, scope: !143)
!148 = !DILocation(line: 158, column: 5, scope: !143)
!149 = !DILocation(line: 156, column: 43, scope: !139)
!150 = !DILocation(line: 156, column: 5, scope: !139)
!151 = distinct !{!151, !141, !152, !153}
!152 = !DILocation(line: 158, column: 5, scope: !135)
!153 = !{!"llvm.loop.mustprogress"}
!154 = !DILocation(line: 160, column: 5, scope: !122)
!155 = !DILocalVariable(name: "i", scope: !156, file: !35, line: 162, type: !6)
!156 = distinct !DILexicalBlock(scope: !122, file: !35, line: 162, column: 5)
!157 = !DILocation(line: 162, column: 21, scope: !156)
!158 = !DILocation(line: 162, column: 10, scope: !156)
!159 = !DILocation(line: 162, column: 28, scope: !160)
!160 = distinct !DILexicalBlock(scope: !156, file: !35, line: 162, column: 5)
!161 = !DILocation(line: 162, column: 30, scope: !160)
!162 = !DILocation(line: 162, column: 5, scope: !156)
!163 = !DILocation(line: 163, column: 30, scope: !164)
!164 = distinct !DILexicalBlock(scope: !160, file: !35, line: 162, column: 47)
!165 = !DILocation(line: 163, column: 28, scope: !164)
!166 = !DILocation(line: 163, column: 15, scope: !164)
!167 = !DILocation(line: 164, column: 5, scope: !164)
!168 = !DILocation(line: 162, column: 43, scope: !160)
!169 = !DILocation(line: 162, column: 5, scope: !160)
!170 = distinct !{!170, !162, !171, !153}
!171 = !DILocation(line: 164, column: 5, scope: !156)
!172 = !DILocation(line: 171, column: 5, scope: !122)
!173 = !DILocation(line: 172, column: 5, scope: !122)
!174 = !DILocation(line: 174, column: 5, scope: !122)
!175 = distinct !DISubprogram(name: "run", scope: !35, file: !35, line: 123, type: !176, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!176 = !DISubroutineType(types: !177)
!177 = !{!5, !5}
!178 = !DILocalVariable(name: "arg", arg: 1, scope: !175, file: !35, line: 123, type: !5)
!179 = !DILocation(line: 123, column: 11, scope: !175)
!180 = !DILocalVariable(name: "tid", scope: !175, file: !35, line: 125, type: !11)
!181 = !DILocation(line: 125, column: 15, scope: !175)
!182 = !DILocation(line: 125, column: 33, scope: !175)
!183 = !DILocation(line: 125, column: 21, scope: !175)
!184 = !DILocalVariable(name: "i", scope: !185, file: !35, line: 129, type: !125)
!185 = distinct !DILexicalBlock(scope: !175, file: !35, line: 129, column: 5)
!186 = !DILocation(line: 129, column: 14, scope: !185)
!187 = !DILocation(line: 129, column: 10, scope: !185)
!188 = !DILocation(line: 129, column: 21, scope: !189)
!189 = distinct !DILexicalBlock(scope: !185, file: !35, line: 129, column: 5)
!190 = !DILocation(line: 129, column: 23, scope: !189)
!191 = !DILocation(line: 129, column: 28, scope: !189)
!192 = !DILocation(line: 129, column: 31, scope: !189)
!193 = !DILocation(line: 0, scope: !189)
!194 = !DILocation(line: 129, column: 5, scope: !185)
!195 = !DILocalVariable(name: "j", scope: !196, file: !35, line: 133, type: !125)
!196 = distinct !DILexicalBlock(scope: !197, file: !35, line: 133, column: 9)
!197 = distinct !DILexicalBlock(scope: !189, file: !35, line: 129, column: 63)
!198 = !DILocation(line: 133, column: 18, scope: !196)
!199 = !DILocation(line: 133, column: 14, scope: !196)
!200 = !DILocation(line: 133, column: 25, scope: !201)
!201 = distinct !DILexicalBlock(scope: !196, file: !35, line: 133, column: 9)
!202 = !DILocation(line: 133, column: 27, scope: !201)
!203 = !DILocation(line: 133, column: 32, scope: !201)
!204 = !DILocation(line: 133, column: 35, scope: !201)
!205 = !DILocation(line: 0, scope: !201)
!206 = !DILocation(line: 133, column: 9, scope: !196)
!207 = !DILocation(line: 134, column: 21, scope: !208)
!208 = distinct !DILexicalBlock(scope: !201, file: !35, line: 133, column: 67)
!209 = !DILocation(line: 134, column: 13, scope: !208)
!210 = !DILocation(line: 135, column: 13, scope: !208)
!211 = !DILocation(line: 136, column: 9, scope: !208)
!212 = !DILocation(line: 133, column: 63, scope: !201)
!213 = !DILocation(line: 133, column: 9, scope: !201)
!214 = distinct !{!214, !206, !215, !153}
!215 = !DILocation(line: 136, column: 9, scope: !196)
!216 = !DILocalVariable(name: "j", scope: !217, file: !35, line: 137, type: !125)
!217 = distinct !DILexicalBlock(scope: !197, file: !35, line: 137, column: 9)
!218 = !DILocation(line: 137, column: 18, scope: !217)
!219 = !DILocation(line: 137, column: 14, scope: !217)
!220 = !DILocation(line: 137, column: 25, scope: !221)
!221 = distinct !DILexicalBlock(scope: !217, file: !35, line: 137, column: 9)
!222 = !DILocation(line: 137, column: 27, scope: !221)
!223 = !DILocation(line: 137, column: 32, scope: !221)
!224 = !DILocation(line: 137, column: 35, scope: !221)
!225 = !DILocation(line: 0, scope: !221)
!226 = !DILocation(line: 137, column: 9, scope: !217)
!227 = !DILocation(line: 138, column: 21, scope: !228)
!228 = distinct !DILexicalBlock(scope: !221, file: !35, line: 137, column: 67)
!229 = !DILocation(line: 138, column: 13, scope: !228)
!230 = !DILocation(line: 139, column: 9, scope: !228)
!231 = !DILocation(line: 137, column: 63, scope: !221)
!232 = !DILocation(line: 137, column: 9, scope: !221)
!233 = distinct !{!233, !226, !234, !153}
!234 = !DILocation(line: 139, column: 9, scope: !217)
!235 = !DILocation(line: 140, column: 5, scope: !197)
!236 = !DILocation(line: 129, column: 59, scope: !189)
!237 = !DILocation(line: 129, column: 5, scope: !189)
!238 = distinct !{!238, !194, !239, !153}
!239 = !DILocation(line: 140, column: 5, scope: !185)
!240 = !DILocation(line: 141, column: 5, scope: !175)
!241 = distinct !DISubprogram(name: "acquire", scope: !56, file: !56, line: 15, type: !242, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !126)
!242 = !DISubroutineType(types: !243)
!243 = !{null, !11}
!244 = !DILocalVariable(name: "tid", arg: 1, scope: !241, file: !56, line: 15, type: !11)
!245 = !DILocation(line: 15, column: 19, scope: !241)
!246 = !DILocation(line: 17, column: 32, scope: !241)
!247 = !DILocation(line: 17, column: 44, scope: !241)
!248 = !DILocation(line: 17, column: 38, scope: !241)
!249 = !DILocation(line: 17, column: 5, scope: !241)
!250 = !DILocation(line: 18, column: 1, scope: !241)
!251 = distinct !DISubprogram(name: "rec_mcslock_acquire", scope: !58, file: !58, line: 76, type: !252, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!252 = !DISubroutineType(types: !253)
!253 = !{null, !254, !11, !16}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!255 = !DILocalVariable(name: "l", arg: 1, scope: !251, file: !58, line: 76, type: !254)
!256 = !DILocation(line: 76, column: 1, scope: !251)
!257 = !DILocalVariable(name: "id", arg: 2, scope: !251, file: !58, line: 76, type: !11)
!258 = !DILocalVariable(name: "ctx", arg: 3, scope: !251, file: !58, line: 76, type: !16)
!259 = !DILocation(line: 76, column: 1, scope: !260)
!260 = distinct !DILexicalBlock(scope: !261, file: !58, line: 76, column: 1)
!261 = distinct !DILexicalBlock(scope: !251, file: !58, line: 76, column: 1)
!262 = !DILocation(line: 76, column: 1, scope: !261)
!263 = !DILocation(line: 76, column: 1, scope: !264)
!264 = distinct !DILexicalBlock(scope: !251, file: !58, line: 76, column: 1)
!265 = !DILocation(line: 76, column: 1, scope: !266)
!266 = distinct !DILexicalBlock(scope: !264, file: !58, line: 76, column: 1)
!267 = distinct !DISubprogram(name: "release", scope: !56, file: !56, line: 21, type: !242, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !126)
!268 = !DILocalVariable(name: "tid", arg: 1, scope: !267, file: !56, line: 21, type: !11)
!269 = !DILocation(line: 21, column: 19, scope: !267)
!270 = !DILocation(line: 23, column: 39, scope: !267)
!271 = !DILocation(line: 23, column: 33, scope: !267)
!272 = !DILocation(line: 23, column: 5, scope: !267)
!273 = !DILocation(line: 24, column: 1, scope: !267)
!274 = distinct !DISubprogram(name: "rec_mcslock_release", scope: !58, file: !58, line: 76, type: !275, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!275 = !DISubroutineType(types: !276)
!276 = !{null, !254, !16}
!277 = !DILocalVariable(name: "l", arg: 1, scope: !274, file: !58, line: 76, type: !254)
!278 = !DILocation(line: 76, column: 1, scope: !274)
!279 = !DILocalVariable(name: "ctx", arg: 2, scope: !274, file: !58, line: 76, type: !16)
!280 = !DILocation(line: 76, column: 1, scope: !281)
!281 = distinct !DILexicalBlock(scope: !274, file: !58, line: 76, column: 1)
!282 = !DILocation(line: 76, column: 1, scope: !283)
!283 = distinct !DILexicalBlock(scope: !281, file: !58, line: 76, column: 1)
!284 = !DILocation(line: 76, column: 1, scope: !285)
!285 = distinct !DILexicalBlock(scope: !281, file: !58, line: 76, column: 1)
!286 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !287, file: !287, line: 193, type: !288, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!287 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!288 = !DISubroutineType(types: !289)
!289 = !{!11, !290}
!290 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !291, size: 32)
!291 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !28)
!292 = !DILocalVariable(name: "a", arg: 1, scope: !286, file: !287, line: 193, type: !290)
!293 = !DILocation(line: 193, column: 39, scope: !286)
!294 = !DILocation(line: 195, column: 5, scope: !286)
!295 = !{i64 2147944768}
!296 = !DILocalVariable(name: "tmp", scope: !286, file: !287, line: 196, type: !11)
!297 = !DILocation(line: 196, column: 15, scope: !286)
!298 = !DILocation(line: 196, column: 49, scope: !286)
!299 = !DILocation(line: 196, column: 52, scope: !286)
!300 = !DILocation(line: 196, column: 32, scope: !286)
!301 = !DILocation(line: 197, column: 5, scope: !286)
!302 = !{i64 2147944808}
!303 = !DILocation(line: 198, column: 12, scope: !286)
!304 = !DILocation(line: 198, column: 5, scope: !286)
!305 = distinct !DISubprogram(name: "mcslock_acquire", scope: !18, file: !18, line: 89, type: !306, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!306 = !DISubroutineType(types: !307)
!307 = !{null, !308, !16}
!308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!309 = !DILocalVariable(name: "l", arg: 1, scope: !305, file: !18, line: 89, type: !308)
!310 = !DILocation(line: 89, column: 28, scope: !305)
!311 = !DILocalVariable(name: "node", arg: 2, scope: !305, file: !18, line: 89, type: !16)
!312 = !DILocation(line: 89, column: 43, scope: !305)
!313 = !DILocalVariable(name: "pred", scope: !305, file: !18, line: 91, type: !16)
!314 = !DILocation(line: 91, column: 17, scope: !305)
!315 = !DILocation(line: 93, column: 27, scope: !305)
!316 = !DILocation(line: 93, column: 33, scope: !305)
!317 = !DILocation(line: 93, column: 5, scope: !305)
!318 = !DILocation(line: 94, column: 26, scope: !305)
!319 = !DILocation(line: 94, column: 32, scope: !305)
!320 = !DILocation(line: 94, column: 5, scope: !305)
!321 = !DILocation(line: 96, column: 43, scope: !305)
!322 = !DILocation(line: 96, column: 46, scope: !305)
!323 = !DILocation(line: 96, column: 52, scope: !305)
!324 = !DILocation(line: 96, column: 26, scope: !305)
!325 = !DILocation(line: 96, column: 10, scope: !305)
!326 = !DILocation(line: 97, column: 9, scope: !327)
!327 = distinct !DILexicalBlock(scope: !305, file: !18, line: 97, column: 9)
!328 = !DILocation(line: 97, column: 9, scope: !305)
!329 = !DILocation(line: 98, column: 31, scope: !330)
!330 = distinct !DILexicalBlock(scope: !327, file: !18, line: 97, column: 15)
!331 = !DILocation(line: 98, column: 37, scope: !330)
!332 = !DILocation(line: 98, column: 43, scope: !330)
!333 = !DILocation(line: 98, column: 9, scope: !330)
!334 = !DILocation(line: 99, column: 33, scope: !330)
!335 = !DILocation(line: 99, column: 39, scope: !330)
!336 = !DILocation(line: 99, column: 9, scope: !330)
!337 = !DILocation(line: 100, column: 5, scope: !330)
!338 = !DILocation(line: 101, column: 1, scope: !305)
!339 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !287, file: !287, line: 441, type: !340, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!340 = !DISubroutineType(types: !341)
!341 = !{null, !342, !11}
!342 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!343 = !DILocalVariable(name: "a", arg: 1, scope: !339, file: !287, line: 441, type: !342)
!344 = !DILocation(line: 441, column: 34, scope: !339)
!345 = !DILocalVariable(name: "v", arg: 2, scope: !339, file: !287, line: 441, type: !11)
!346 = !DILocation(line: 441, column: 47, scope: !339)
!347 = !DILocation(line: 443, column: 5, scope: !339)
!348 = !{i64 2147946172}
!349 = !DILocation(line: 444, column: 23, scope: !339)
!350 = !DILocation(line: 444, column: 26, scope: !339)
!351 = !DILocation(line: 444, column: 30, scope: !339)
!352 = !DILocation(line: 444, column: 5, scope: !339)
!353 = !DILocation(line: 445, column: 5, scope: !339)
!354 = !{i64 2147946212}
!355 = !DILocation(line: 446, column: 1, scope: !339)
!356 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !287, file: !287, line: 558, type: !357, scopeLine: 559, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!357 = !DISubroutineType(types: !358)
!358 = !{null, !359, !5}
!359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!360 = !DILocalVariable(name: "a", arg: 1, scope: !356, file: !287, line: 558, type: !359)
!361 = !DILocation(line: 558, column: 36, scope: !356)
!362 = !DILocalVariable(name: "v", arg: 2, scope: !356, file: !287, line: 558, type: !5)
!363 = !DILocation(line: 558, column: 45, scope: !356)
!364 = !DILocation(line: 560, column: 5, scope: !356)
!365 = !{i64 2147946874}
!366 = !DILocation(line: 561, column: 23, scope: !356)
!367 = !DILocation(line: 561, column: 26, scope: !356)
!368 = !DILocation(line: 561, column: 30, scope: !356)
!369 = !DILocation(line: 561, column: 5, scope: !356)
!370 = !DILocation(line: 562, column: 5, scope: !356)
!371 = !{i64 2147946914}
!372 = !DILocation(line: 563, column: 1, scope: !356)
!373 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !287, file: !287, line: 875, type: !374, scopeLine: 876, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!374 = !DISubroutineType(types: !375)
!375 = !{!5, !359, !5}
!376 = !DILocalVariable(name: "a", arg: 1, scope: !373, file: !287, line: 875, type: !359)
!377 = !DILocation(line: 875, column: 31, scope: !373)
!378 = !DILocalVariable(name: "v", arg: 2, scope: !373, file: !287, line: 875, type: !5)
!379 = !DILocation(line: 875, column: 40, scope: !373)
!380 = !DILocation(line: 877, column: 5, scope: !373)
!381 = !{i64 2147948512}
!382 = !DILocalVariable(name: "tmp", scope: !373, file: !287, line: 878, type: !5)
!383 = !DILocation(line: 878, column: 11, scope: !373)
!384 = !DILocation(line: 879, column: 38, scope: !373)
!385 = !DILocation(line: 879, column: 41, scope: !373)
!386 = !DILocation(line: 879, column: 53, scope: !373)
!387 = !DILocation(line: 879, column: 17, scope: !373)
!388 = !DILocation(line: 880, column: 5, scope: !373)
!389 = !{i64 2147948552}
!390 = !DILocation(line: 881, column: 12, scope: !373)
!391 = !DILocation(line: 881, column: 5, scope: !373)
!392 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !287, file: !287, line: 545, type: !357, scopeLine: 546, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!393 = !DILocalVariable(name: "a", arg: 1, scope: !392, file: !287, line: 545, type: !359)
!394 = !DILocation(line: 545, column: 36, scope: !392)
!395 = !DILocalVariable(name: "v", arg: 2, scope: !392, file: !287, line: 545, type: !5)
!396 = !DILocation(line: 545, column: 45, scope: !392)
!397 = !DILocation(line: 547, column: 5, scope: !392)
!398 = !{i64 2147946796}
!399 = !DILocation(line: 548, column: 23, scope: !392)
!400 = !DILocation(line: 548, column: 26, scope: !392)
!401 = !DILocation(line: 548, column: 30, scope: !392)
!402 = !DILocation(line: 548, column: 5, scope: !392)
!403 = !DILocation(line: 549, column: 5, scope: !392)
!404 = !{i64 2147946836}
!405 = !DILocation(line: 550, column: 1, scope: !392)
!406 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !407, file: !407, line: 4390, type: !408, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!407 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!408 = !DISubroutineType(types: !409)
!409 = !{!11, !290, !11}
!410 = !DILocalVariable(name: "a", arg: 1, scope: !406, file: !407, line: 4390, type: !290)
!411 = !DILocation(line: 4390, column: 43, scope: !406)
!412 = !DILocalVariable(name: "c", arg: 2, scope: !406, file: !407, line: 4390, type: !11)
!413 = !DILocation(line: 4390, column: 56, scope: !406)
!414 = !DILocalVariable(name: "ret", scope: !406, file: !407, line: 4392, type: !11)
!415 = !DILocation(line: 4392, column: 15, scope: !406)
!416 = !DILocation(line: 4392, column: 21, scope: !406)
!417 = !DILocalVariable(name: "o", scope: !406, file: !407, line: 4393, type: !11)
!418 = !DILocation(line: 4393, column: 15, scope: !406)
!419 = !DILocalVariable(name: "tmp", scope: !420, file: !407, line: 4394, type: !125)
!420 = distinct !DILexicalBlock(scope: !406, file: !407, line: 4394, column: 5)
!421 = !DILocation(line: 4394, column: 5, scope: !420)
!422 = !DILocation(line: 4394, column: 5, scope: !423)
!423 = distinct !DILexicalBlock(scope: !420, file: !407, line: 4394, column: 5)
!424 = !DILocation(line: 4395, column: 9, scope: !425)
!425 = distinct !DILexicalBlock(scope: !423, file: !407, line: 4394, column: 52)
!426 = !DILocation(line: 4395, column: 9, scope: !427)
!427 = distinct !DILexicalBlock(scope: !425, file: !407, line: 4395, column: 9)
!428 = !DILocation(line: 4396, column: 15, scope: !425)
!429 = !DILocation(line: 4396, column: 13, scope: !425)
!430 = distinct !{!430, !421, !431, !153}
!431 = !DILocation(line: 4397, column: 5, scope: !420)
!432 = !DILocation(line: 4398, column: 12, scope: !406)
!433 = !DILocation(line: 4398, column: 5, scope: !406)
!434 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !287, file: !287, line: 179, type: !288, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!435 = !DILocalVariable(name: "a", arg: 1, scope: !434, file: !287, line: 179, type: !290)
!436 = !DILocation(line: 179, column: 39, scope: !434)
!437 = !DILocation(line: 181, column: 5, scope: !434)
!438 = !{i64 2147944690}
!439 = !DILocalVariable(name: "tmp", scope: !434, file: !287, line: 182, type: !11)
!440 = !DILocation(line: 182, column: 15, scope: !434)
!441 = !DILocation(line: 182, column: 49, scope: !434)
!442 = !DILocation(line: 182, column: 52, scope: !434)
!443 = !DILocation(line: 182, column: 32, scope: !434)
!444 = !DILocation(line: 183, column: 5, scope: !434)
!445 = !{i64 2147944730}
!446 = !DILocation(line: 184, column: 12, scope: !434)
!447 = !DILocation(line: 184, column: 5, scope: !434)
!448 = distinct !DISubprogram(name: "mcslock_release", scope: !18, file: !18, line: 110, type: !306, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!449 = !DILocalVariable(name: "l", arg: 1, scope: !448, file: !18, line: 110, type: !308)
!450 = !DILocation(line: 110, column: 28, scope: !448)
!451 = !DILocalVariable(name: "node", arg: 2, scope: !448, file: !18, line: 110, type: !16)
!452 = !DILocation(line: 110, column: 43, scope: !448)
!453 = !DILocalVariable(name: "next", scope: !448, file: !18, line: 112, type: !16)
!454 = !DILocation(line: 112, column: 17, scope: !448)
!455 = !DILocation(line: 114, column: 30, scope: !456)
!456 = distinct !DILexicalBlock(scope: !448, file: !18, line: 114, column: 9)
!457 = !DILocation(line: 114, column: 36, scope: !456)
!458 = !DILocation(line: 114, column: 9, scope: !456)
!459 = !DILocation(line: 114, column: 42, scope: !456)
!460 = !DILocation(line: 114, column: 9, scope: !448)
!461 = !DILocation(line: 115, column: 54, scope: !462)
!462 = distinct !DILexicalBlock(scope: !456, file: !18, line: 114, column: 51)
!463 = !DILocation(line: 115, column: 57, scope: !462)
!464 = !DILocation(line: 115, column: 63, scope: !462)
!465 = !DILocation(line: 115, column: 30, scope: !462)
!466 = !DILocation(line: 115, column: 14, scope: !462)
!467 = !DILocation(line: 116, column: 13, scope: !468)
!468 = distinct !DILexicalBlock(scope: !462, file: !18, line: 116, column: 13)
!469 = !DILocation(line: 116, column: 21, scope: !468)
!470 = !DILocation(line: 116, column: 18, scope: !468)
!471 = !DILocation(line: 116, column: 13, scope: !462)
!472 = !DILocation(line: 117, column: 13, scope: !473)
!473 = distinct !DILexicalBlock(scope: !468, file: !18, line: 116, column: 27)
!474 = !DILocation(line: 119, column: 35, scope: !462)
!475 = !DILocation(line: 119, column: 41, scope: !462)
!476 = !DILocation(line: 119, column: 9, scope: !462)
!477 = !DILocation(line: 120, column: 5, scope: !462)
!478 = !DILocation(line: 121, column: 47, scope: !448)
!479 = !DILocation(line: 121, column: 53, scope: !448)
!480 = !DILocation(line: 121, column: 26, scope: !448)
!481 = !DILocation(line: 121, column: 10, scope: !448)
!482 = !DILocation(line: 122, column: 26, scope: !448)
!483 = !DILocation(line: 122, column: 32, scope: !448)
!484 = !DILocation(line: 122, column: 5, scope: !448)
!485 = !DILocation(line: 123, column: 1, scope: !448)
!486 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !287, file: !287, line: 319, type: !487, scopeLine: 320, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!487 = !DISubroutineType(types: !488)
!488 = !{!5, !489}
!489 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !490, size: 32)
!490 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!491 = !DILocalVariable(name: "a", arg: 1, scope: !486, file: !287, line: 319, type: !489)
!492 = !DILocation(line: 319, column: 41, scope: !486)
!493 = !DILocation(line: 321, column: 5, scope: !486)
!494 = !{i64 2147945470}
!495 = !DILocalVariable(name: "tmp", scope: !486, file: !287, line: 322, type: !5)
!496 = !DILocation(line: 322, column: 11, scope: !486)
!497 = !DILocation(line: 322, column: 42, scope: !486)
!498 = !DILocation(line: 322, column: 45, scope: !486)
!499 = !DILocation(line: 322, column: 25, scope: !486)
!500 = !DILocation(line: 323, column: 5, scope: !486)
!501 = !{i64 2147945510}
!502 = !DILocation(line: 324, column: 12, scope: !486)
!503 = !DILocation(line: 324, column: 5, scope: !486)
!504 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !287, file: !287, line: 1291, type: !505, scopeLine: 1292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!505 = !DISubroutineType(types: !506)
!506 = !{!5, !359, !5, !5}
!507 = !DILocalVariable(name: "a", arg: 1, scope: !504, file: !287, line: 1291, type: !359)
!508 = !DILocation(line: 1291, column: 38, scope: !504)
!509 = !DILocalVariable(name: "e", arg: 2, scope: !504, file: !287, line: 1291, type: !5)
!510 = !DILocation(line: 1291, column: 47, scope: !504)
!511 = !DILocalVariable(name: "v", arg: 3, scope: !504, file: !287, line: 1291, type: !5)
!512 = !DILocation(line: 1291, column: 56, scope: !504)
!513 = !DILocalVariable(name: "exp", scope: !504, file: !287, line: 1293, type: !5)
!514 = !DILocation(line: 1293, column: 11, scope: !504)
!515 = !DILocation(line: 1293, column: 25, scope: !504)
!516 = !DILocation(line: 1294, column: 5, scope: !504)
!517 = !{i64 2147950584}
!518 = !DILocation(line: 1295, column: 34, scope: !504)
!519 = !DILocation(line: 1295, column: 37, scope: !504)
!520 = !DILocation(line: 1295, column: 55, scope: !504)
!521 = !DILocation(line: 1295, column: 5, scope: !504)
!522 = !DILocation(line: 1297, column: 5, scope: !504)
!523 = !{i64 2147950626}
!524 = !DILocation(line: 1298, column: 12, scope: !504)
!525 = !DILocation(line: 1298, column: 5, scope: !504)
!526 = distinct !DISubprogram(name: "vatomicptr_await_neq_rlx", scope: !407, file: !407, line: 4358, type: !527, scopeLine: 4359, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!527 = !DISubroutineType(types: !528)
!528 = !{!5, !489, !5}
!529 = !DILocalVariable(name: "a", arg: 1, scope: !526, file: !407, line: 4358, type: !489)
!530 = !DILocation(line: 4358, column: 46, scope: !526)
!531 = !DILocalVariable(name: "c", arg: 2, scope: !526, file: !407, line: 4358, type: !5)
!532 = !DILocation(line: 4358, column: 55, scope: !526)
!533 = !DILocalVariable(name: "cur", scope: !526, file: !407, line: 4360, type: !5)
!534 = !DILocation(line: 4360, column: 11, scope: !526)
!535 = !DILocalVariable(name: "tmp", scope: !536, file: !407, line: 4361, type: !125)
!536 = distinct !DILexicalBlock(scope: !526, file: !407, line: 4361, column: 5)
!537 = !DILocation(line: 4361, column: 5, scope: !536)
!538 = !DILocation(line: 4361, column: 5, scope: !539)
!539 = distinct !DILexicalBlock(scope: !536, file: !407, line: 4361, column: 5)
!540 = !DILocation(line: 4362, column: 9, scope: !541)
!541 = distinct !DILexicalBlock(scope: !539, file: !407, line: 4361, column: 60)
!542 = !DILocation(line: 4362, column: 9, scope: !543)
!543 = distinct !DILexicalBlock(scope: !541, file: !407, line: 4362, column: 9)
!544 = distinct !{!544, !537, !545, !153}
!545 = !DILocation(line: 4363, column: 5, scope: !536)
!546 = !DILocation(line: 4364, column: 12, scope: !526)
!547 = !DILocation(line: 4364, column: 5, scope: !526)
!548 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !287, file: !287, line: 305, type: !487, scopeLine: 306, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!549 = !DILocalVariable(name: "a", arg: 1, scope: !548, file: !287, line: 305, type: !489)
!550 = !DILocation(line: 305, column: 41, scope: !548)
!551 = !DILocation(line: 307, column: 5, scope: !548)
!552 = !{i64 2147945392}
!553 = !DILocalVariable(name: "tmp", scope: !548, file: !287, line: 308, type: !5)
!554 = !DILocation(line: 308, column: 11, scope: !548)
!555 = !DILocation(line: 308, column: 42, scope: !548)
!556 = !DILocation(line: 308, column: 45, scope: !548)
!557 = !DILocation(line: 308, column: 25, scope: !548)
!558 = !DILocation(line: 309, column: 5, scope: !548)
!559 = !{i64 2147945432}
!560 = !DILocation(line: 310, column: 12, scope: !548)
!561 = !DILocation(line: 310, column: 5, scope: !548)
!562 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !287, file: !287, line: 428, type: !340, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!563 = !DILocalVariable(name: "a", arg: 1, scope: !562, file: !287, line: 428, type: !342)
!564 = !DILocation(line: 428, column: 34, scope: !562)
!565 = !DILocalVariable(name: "v", arg: 2, scope: !562, file: !287, line: 428, type: !11)
!566 = !DILocation(line: 428, column: 47, scope: !562)
!567 = !DILocation(line: 430, column: 5, scope: !562)
!568 = !{i64 2147946094}
!569 = !DILocation(line: 431, column: 23, scope: !562)
!570 = !DILocation(line: 431, column: 26, scope: !562)
!571 = !DILocation(line: 431, column: 30, scope: !562)
!572 = !DILocation(line: 431, column: 5, scope: !562)
!573 = !DILocation(line: 432, column: 5, scope: !562)
!574 = !{i64 2147946134}
!575 = !DILocation(line: 433, column: 1, scope: !562)
