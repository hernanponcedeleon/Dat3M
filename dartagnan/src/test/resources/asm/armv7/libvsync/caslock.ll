; ModuleID = '/opt/libvsync/test/spinlock/caslock.c'
source_filename = "/opt/libvsync/test/spinlock/caslock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.caslock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !51
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !12
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !19
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !24
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 1 + 0)\00", align 1, !dbg !28
@lock = dso_local global %struct.caslock_s zeroinitializer, align 4, !dbg !33

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !61 {
  ret void, !dbg !64
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !65 {
  ret void, !dbg !66
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !67 {
  ret void, !dbg !68
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !69 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !70
  %2 = add i32 %1, 1, !dbg !70
  store i32 %2, ptr @g_cs_x, align 4, !dbg !70
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !71
  %4 = add i32 %3, 1, !dbg !71
  store i32 %4, ptr @g_cs_y, align 4, !dbg !71
  ret void, !dbg !72
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !73 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !74
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !74
  %3 = icmp eq i32 %1, %2, !dbg !74
  br i1 %3, label %4, label %5, !dbg !77

4:                                                ; preds = %0
  br label %6, !dbg !77

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !74
  unreachable, !dbg !74

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !78
  %8 = icmp eq i32 %7, 4, !dbg !78
  br i1 %8, label %9, label %10, !dbg !81

9:                                                ; preds = %6
  br label %11, !dbg !81

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !78
  unreachable, !dbg !78

11:                                               ; preds = %9
  ret void, !dbg !82
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !83 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !88, !DIExpression(), !95)
  call void @init(), !dbg !96
    #dbg_declare(ptr %3, !97, !DIExpression(), !99)
  store i32 0, ptr %3, align 4, !dbg !99
  br label %5, !dbg !100

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !101
  %7 = icmp ult i32 %6, 3, !dbg !103
  br i1 %7, label %8, label %17, !dbg !104

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !105
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !107
  %11 = load i32, ptr %3, align 4, !dbg !108
  %12 = inttoptr i32 %11 to ptr, !dbg !109
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !110
  br label %14, !dbg !111

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !112
  %16 = add i32 %15, 1, !dbg !112
  store i32 %16, ptr %3, align 4, !dbg !112
  br label %5, !dbg !113, !llvm.loop !114

17:                                               ; preds = %5
  call void @post(), !dbg !117
    #dbg_declare(ptr %4, !118, !DIExpression(), !120)
  store i32 0, ptr %4, align 4, !dbg !120
  br label %18, !dbg !121

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !122
  %20 = icmp ult i32 %19, 3, !dbg !124
  br i1 %20, label %21, label %29, !dbg !125

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !126
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !128
  %24 = load i32, ptr %23, align 4, !dbg !128
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !129
  br label %26, !dbg !130

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !131
  %28 = add i32 %27, 1, !dbg !131
  store i32 %28, ptr %4, align 4, !dbg !131
  br label %18, !dbg !132, !llvm.loop !133

29:                                               ; preds = %18
  call void @check(), !dbg !135
  call void @fini(), !dbg !136
  ret i32 0, !dbg !137
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !138 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !141, !DIExpression(), !142)
    #dbg_declare(ptr %3, !143, !DIExpression(), !144)
  %7 = load ptr, ptr %2, align 4, !dbg !145
  %8 = ptrtoint ptr %7 to i32, !dbg !146
  store i32 %8, ptr %3, align 4, !dbg !144
    #dbg_declare(ptr %4, !147, !DIExpression(), !149)
  store i32 0, ptr %4, align 4, !dbg !149
  br label %9, !dbg !150

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !151
  %11 = icmp eq i32 %10, 0, !dbg !153
  br i1 %11, label %21, label %12, !dbg !154

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !155
  %14 = icmp eq i32 %13, 1, !dbg !155
  br i1 %14, label %15, label %19, !dbg !155

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !155
  %17 = add i32 %16, 1, !dbg !155
  %18 = icmp ult i32 %17, 2, !dbg !155
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !156
  br label %21, !dbg !154

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !157

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !158, !DIExpression(), !161)
  store i32 0, ptr %5, align 4, !dbg !161
  br label %24, !dbg !162

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !163
  %26 = icmp eq i32 %25, 0, !dbg !165
  br i1 %26, label %36, label %27, !dbg !166

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !167
  %29 = icmp eq i32 %28, 1, !dbg !167
  br i1 %29, label %30, label %34, !dbg !167

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !167
  %32 = add i32 %31, 1, !dbg !167
  %33 = icmp ult i32 %32, 1, !dbg !167
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !168
  br label %36, !dbg !166

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !169

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !170
  call void @acquire(i32 noundef %39), !dbg !172
  call void @cs(), !dbg !173
  br label %40, !dbg !174

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !175
  %42 = add nsw i32 %41, 1, !dbg !175
  store i32 %42, ptr %5, align 4, !dbg !175
  br label %24, !dbg !176, !llvm.loop !177

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !179, !DIExpression(), !181)
  store i32 0, ptr %6, align 4, !dbg !181
  br label %44, !dbg !182

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !183
  %46 = icmp eq i32 %45, 0, !dbg !185
  br i1 %46, label %56, label %47, !dbg !186

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !187
  %49 = icmp eq i32 %48, 1, !dbg !187
  br i1 %49, label %50, label %54, !dbg !187

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !187
  %52 = add i32 %51, 1, !dbg !187
  %53 = icmp ult i32 %52, 1, !dbg !187
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !188
  br label %56, !dbg !186

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !189

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !190
  call void @release(i32 noundef %59), !dbg !192
  br label %60, !dbg !193

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !194
  %62 = add nsw i32 %61, 1, !dbg !194
  store i32 %62, ptr %6, align 4, !dbg !194
  br label %44, !dbg !195, !llvm.loop !196

63:                                               ; preds = %56
  br label %64, !dbg !198

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !199
  %66 = add nsw i32 %65, 1, !dbg !199
  store i32 %66, ptr %4, align 4, !dbg !199
  br label %9, !dbg !200, !llvm.loop !201

67:                                               ; preds = %21
  ret ptr null, !dbg !203
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !204 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !207, !DIExpression(), !208)
  %4 = load i32, ptr %2, align 4, !dbg !209
  %5 = icmp eq i32 %4, 2, !dbg !211
  br i1 %5, label %6, label %11, !dbg !212

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !213, !DIExpression(), !217)
  %7 = call zeroext i1 @caslock_tryacquire(ptr noundef @lock), !dbg !218
  %8 = zext i1 %7 to i8, !dbg !217
  store i8 %8, ptr %3, align 1, !dbg !217
  %9 = load i8, ptr %3, align 1, !dbg !219
  %10 = trunc i8 %9 to i1, !dbg !219
  call void @verification_assume(i1 noundef zeroext %10), !dbg !220
  br label %12, !dbg !221

11:                                               ; preds = %1
  call void @caslock_acquire(ptr noundef @lock), !dbg !222
  br label %12

12:                                               ; preds = %11, %6
  ret void, !dbg !224
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @caslock_tryacquire(ptr noundef %0) #0 !dbg !225 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !229, !DIExpression(), !230)
  %3 = load ptr, ptr %2, align 4, !dbg !231
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !232
  %5 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !233
  %6 = icmp eq i32 %5, 0, !dbg !234
  ret i1 %6, !dbg !235
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_assume(i1 noundef zeroext %0) #0 !dbg !236 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !240, !DIExpression(), !241)
  br label %4, !dbg !242

4:                                                ; preds = %1
  br label %5, !dbg !243

5:                                                ; preds = %4
  %6 = load i8, ptr %2, align 1, !dbg !245
  %7 = trunc i8 %6 to i1, !dbg !245
  br label %8, !dbg !245

8:                                                ; preds = %5
  br label %9, !dbg !247

9:                                                ; preds = %8
  br label %10, !dbg !245

10:                                               ; preds = %9
  br label %11, !dbg !243

11:                                               ; preds = %10
  ret void, !dbg !249
}

; Function Attrs: noinline nounwind optnone
define internal void @caslock_acquire(ptr noundef %0) #0 !dbg !250 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !253, !DIExpression(), !254)
  %3 = load ptr, ptr %2, align 4, !dbg !255
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !256
  %5 = call i32 @vatomic32_await_eq_set_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !257
  ret void, !dbg !258
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !259 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !260, !DIExpression(), !261)
  br label %3, !dbg !262

3:                                                ; preds = %1
  br label %4, !dbg !263

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !265
  br label %6, !dbg !265

6:                                                ; preds = %4
  br label %7, !dbg !267

7:                                                ; preds = %6
  br label %8, !dbg !265

8:                                                ; preds = %7
  br label %9, !dbg !263

9:                                                ; preds = %8
  call void @caslock_release(ptr noundef @lock), !dbg !269
  ret void, !dbg !270
}

; Function Attrs: noinline nounwind optnone
define internal void @caslock_release(ptr noundef %0) #0 !dbg !271 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !272, !DIExpression(), !273)
  %3 = load ptr, ptr %2, align 4, !dbg !274
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !275
  call void @vatomic32_write_rel(ptr noundef %4, i32 noundef 0), !dbg !276
  ret void, !dbg !277
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !278 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !283, !DIExpression(), !284)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !285, !DIExpression(), !286)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !287, !DIExpression(), !288)
    #dbg_declare(ptr %7, !289, !DIExpression(), !290)
    #dbg_declare(ptr %8, !291, !DIExpression(), !292)
  %9 = load i32, ptr %6, align 4, !dbg !293
  %10 = load i32, ptr %5, align 4, !dbg !294
  %11 = load ptr, ptr %4, align 4, !dbg !295
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !296
  %13 = call { i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0Admb ish \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #5, !dbg !297, !srcloc !298
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !297
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !297
  store i32 %14, ptr %7, align 4, !dbg !297
  store i32 %15, ptr %8, align 4, !dbg !297
  %16 = load i32, ptr %7, align 4, !dbg !299
  ret i32 %16, !dbg !300
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_set_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !301 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !303, !DIExpression(), !304)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !305, !DIExpression(), !306)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !307, !DIExpression(), !308)
  br label %7, !dbg !309

7:                                                ; preds = %11, %3
  %8 = load ptr, ptr %4, align 4, !dbg !310
  %9 = load i32, ptr %5, align 4, !dbg !312
  %10 = call i32 @vatomic32_await_eq_rlx(ptr noundef %8, i32 noundef %9), !dbg !313
  br label %11, !dbg !314

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 4, !dbg !315
  %13 = load i32, ptr %5, align 4, !dbg !316
  %14 = load i32, ptr %6, align 4, !dbg !317
  %15 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %12, i32 noundef %13, i32 noundef %14), !dbg !318
  %16 = load i32, ptr %5, align 4, !dbg !319
  %17 = icmp ne i32 %15, %16, !dbg !320
  br i1 %17, label %7, label %18, !dbg !314, !llvm.loop !321

18:                                               ; preds = %11
  %19 = load i32, ptr %5, align 4, !dbg !323
  ret i32 %19, !dbg !324
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !325 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !330, !DIExpression(), !331)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !332, !DIExpression(), !333)
    #dbg_declare(ptr %5, !334, !DIExpression(), !335)
  %7 = load i32, ptr %4, align 4, !dbg !336
  store i32 %7, ptr %5, align 4, !dbg !335
    #dbg_declare(ptr %6, !337, !DIExpression(), !338)
  store i32 0, ptr %6, align 4, !dbg !338
  br label %8, !dbg !339

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4, !dbg !339
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !339
  store i32 %10, ptr %6, align 4, !dbg !339
  %11 = load i32, ptr %4, align 4, !dbg !339
  %12 = icmp ne i32 %10, %11, !dbg !339
  br i1 %12, label %13, label %15, !dbg !339

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !340, !srcloc !342
  %14 = load i32, ptr %6, align 4, !dbg !343
  store i32 %14, ptr %5, align 4, !dbg !344
  br label %8, !dbg !339, !llvm.loop !345

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4, !dbg !347
  ret i32 %16, !dbg !348
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !349 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !352, !DIExpression(), !353)
    #dbg_declare(ptr %3, !354, !DIExpression(), !355)
  %4 = load ptr, ptr %2, align 4, !dbg !356
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !357
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !358, !srcloc !359
  store i32 %6, ptr %3, align 4, !dbg !358
  %7 = load i32, ptr %3, align 4, !dbg !360
  ret i32 %7, !dbg !361
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !362 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !365, !DIExpression(), !366)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !367, !DIExpression(), !368)
  %5 = load i32, ptr %4, align 4, !dbg !369
  %6 = load ptr, ptr %3, align 4, !dbg !370
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !371
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !372, !srcloc !373
  ret void, !dbg !374
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!53, !54, !55, !56, !57, !58, !59}
!llvm.ident = !{!60}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !14, line: 105, type: !46, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !11, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/caslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "4ce40ddb70bd2ebe6cd7e2c2b72a8604")
!4 = !{!5, !6}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !{!12, !19, !24, !28, !33, !0, !51}
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !15, isLocal: true, isDefinition: true)
!14 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!15 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 136, elements: !17)
!16 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!17 = !{!18}
!18 = !DISubrange(count: 17)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 408, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 51)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 136, elements: !17)
!27 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !16)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !14, line: 118, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 176, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 22)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !35, line: 11, type: !36, isLocal: false, isDefinition: true)
!35 = !DIFile(filename: "libvsync/test/spinlock/caslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "4ce40ddb70bd2ebe6cd7e2c2b72a8604")
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "caslock_t", file: !37, line: 22, baseType: !38)
!37 = !DIFile(filename: "libvsync/include/vsync/spinlock/caslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9bdc916cb4c7f37ddf64021d12109a8a")
!38 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "caslock_s", file: !37, line: 20, size: 32, elements: !39)
!39 = !{!40}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !38, file: !37, line: 21, baseType: !41, size: 32, align: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !42, line: 35, baseType: !43)
!42 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !42, line: 33, size: 32, align: 32, elements: !44)
!44 = !{!45}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !43, file: !42, line: 34, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !47)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !48, line: 26, baseType: !49)
!48 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !50, line: 42, baseType: !10)
!50 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !14, line: 106, type: !46, isLocal: true, isDefinition: true)
!53 = !{i32 7, !"Dwarf Version", i32 5}
!54 = !{i32 2, !"Debug Info Version", i32 3}
!55 = !{i32 1, !"wchar_size", i32 4}
!56 = !{i32 1, !"min_enum_size", i32 4}
!57 = !{i32 8, !"PIC Level", i32 2}
!58 = !{i32 7, !"PIE Level", i32 2}
!59 = !{i32 7, !"frame-pointer", i32 2}
!60 = !{!"Debian clang version 19.1.7 (3+b1)"}
!61 = distinct !DISubprogram(name: "init", scope: !14, file: !14, line: 73, type: !62, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!62 = !DISubroutineType(types: !63)
!63 = !{null}
!64 = !DILocation(line: 75, column: 1, scope: !61)
!65 = distinct !DISubprogram(name: "post", scope: !14, file: !14, line: 82, type: !62, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!66 = !DILocation(line: 84, column: 1, scope: !65)
!67 = distinct !DISubprogram(name: "fini", scope: !14, file: !14, line: 91, type: !62, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!68 = !DILocation(line: 93, column: 1, scope: !67)
!69 = distinct !DISubprogram(name: "cs", scope: !14, file: !14, line: 109, type: !62, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!70 = !DILocation(line: 111, column: 11, scope: !69)
!71 = !DILocation(line: 112, column: 11, scope: !69)
!72 = !DILocation(line: 113, column: 1, scope: !69)
!73 = distinct !DISubprogram(name: "check", scope: !14, file: !14, line: 115, type: !62, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!74 = !DILocation(line: 117, column: 5, scope: !75)
!75 = distinct !DILexicalBlock(scope: !76, file: !14, line: 117, column: 5)
!76 = distinct !DILexicalBlock(scope: !73, file: !14, line: 117, column: 5)
!77 = !DILocation(line: 117, column: 5, scope: !76)
!78 = !DILocation(line: 118, column: 5, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !14, line: 118, column: 5)
!80 = distinct !DILexicalBlock(scope: !73, file: !14, line: 118, column: 5)
!81 = !DILocation(line: 118, column: 5, scope: !80)
!82 = !DILocation(line: 119, column: 1, scope: !73)
!83 = distinct !DISubprogram(name: "main", scope: !14, file: !14, line: 145, type: !84, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !87)
!84 = !DISubroutineType(types: !85)
!85 = !{!86}
!86 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!87 = !{}
!88 = !DILocalVariable(name: "t", scope: !83, file: !14, line: 147, type: !89)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !90, size: 96, elements: !93)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !91, line: 27, baseType: !92)
!91 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!92 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!93 = !{!94}
!94 = !DISubrange(count: 3)
!95 = !DILocation(line: 147, column: 15, scope: !83)
!96 = !DILocation(line: 154, column: 5, scope: !83)
!97 = !DILocalVariable(name: "i", scope: !98, file: !14, line: 156, type: !6)
!98 = distinct !DILexicalBlock(scope: !83, file: !14, line: 156, column: 5)
!99 = !DILocation(line: 156, column: 21, scope: !98)
!100 = !DILocation(line: 156, column: 10, scope: !98)
!101 = !DILocation(line: 156, column: 28, scope: !102)
!102 = distinct !DILexicalBlock(scope: !98, file: !14, line: 156, column: 5)
!103 = !DILocation(line: 156, column: 30, scope: !102)
!104 = !DILocation(line: 156, column: 5, scope: !98)
!105 = !DILocation(line: 157, column: 33, scope: !106)
!106 = distinct !DILexicalBlock(scope: !102, file: !14, line: 156, column: 47)
!107 = !DILocation(line: 157, column: 31, scope: !106)
!108 = !DILocation(line: 157, column: 53, scope: !106)
!109 = !DILocation(line: 157, column: 45, scope: !106)
!110 = !DILocation(line: 157, column: 15, scope: !106)
!111 = !DILocation(line: 158, column: 5, scope: !106)
!112 = !DILocation(line: 156, column: 43, scope: !102)
!113 = !DILocation(line: 156, column: 5, scope: !102)
!114 = distinct !{!114, !104, !115, !116}
!115 = !DILocation(line: 158, column: 5, scope: !98)
!116 = !{!"llvm.loop.mustprogress"}
!117 = !DILocation(line: 160, column: 5, scope: !83)
!118 = !DILocalVariable(name: "i", scope: !119, file: !14, line: 162, type: !6)
!119 = distinct !DILexicalBlock(scope: !83, file: !14, line: 162, column: 5)
!120 = !DILocation(line: 162, column: 21, scope: !119)
!121 = !DILocation(line: 162, column: 10, scope: !119)
!122 = !DILocation(line: 162, column: 28, scope: !123)
!123 = distinct !DILexicalBlock(scope: !119, file: !14, line: 162, column: 5)
!124 = !DILocation(line: 162, column: 30, scope: !123)
!125 = !DILocation(line: 162, column: 5, scope: !119)
!126 = !DILocation(line: 163, column: 30, scope: !127)
!127 = distinct !DILexicalBlock(scope: !123, file: !14, line: 162, column: 47)
!128 = !DILocation(line: 163, column: 28, scope: !127)
!129 = !DILocation(line: 163, column: 15, scope: !127)
!130 = !DILocation(line: 164, column: 5, scope: !127)
!131 = !DILocation(line: 162, column: 43, scope: !123)
!132 = !DILocation(line: 162, column: 5, scope: !123)
!133 = distinct !{!133, !125, !134, !116}
!134 = !DILocation(line: 164, column: 5, scope: !119)
!135 = !DILocation(line: 171, column: 5, scope: !83)
!136 = !DILocation(line: 172, column: 5, scope: !83)
!137 = !DILocation(line: 174, column: 5, scope: !83)
!138 = distinct !DISubprogram(name: "run", scope: !14, file: !14, line: 123, type: !139, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!139 = !DISubroutineType(types: !140)
!140 = !{!5, !5}
!141 = !DILocalVariable(name: "arg", arg: 1, scope: !138, file: !14, line: 123, type: !5)
!142 = !DILocation(line: 123, column: 11, scope: !138)
!143 = !DILocalVariable(name: "tid", scope: !138, file: !14, line: 125, type: !46)
!144 = !DILocation(line: 125, column: 15, scope: !138)
!145 = !DILocation(line: 125, column: 33, scope: !138)
!146 = !DILocation(line: 125, column: 21, scope: !138)
!147 = !DILocalVariable(name: "i", scope: !148, file: !14, line: 129, type: !86)
!148 = distinct !DILexicalBlock(scope: !138, file: !14, line: 129, column: 5)
!149 = !DILocation(line: 129, column: 14, scope: !148)
!150 = !DILocation(line: 129, column: 10, scope: !148)
!151 = !DILocation(line: 129, column: 21, scope: !152)
!152 = distinct !DILexicalBlock(scope: !148, file: !14, line: 129, column: 5)
!153 = !DILocation(line: 129, column: 23, scope: !152)
!154 = !DILocation(line: 129, column: 28, scope: !152)
!155 = !DILocation(line: 129, column: 31, scope: !152)
!156 = !DILocation(line: 0, scope: !152)
!157 = !DILocation(line: 129, column: 5, scope: !148)
!158 = !DILocalVariable(name: "j", scope: !159, file: !14, line: 133, type: !86)
!159 = distinct !DILexicalBlock(scope: !160, file: !14, line: 133, column: 9)
!160 = distinct !DILexicalBlock(scope: !152, file: !14, line: 129, column: 63)
!161 = !DILocation(line: 133, column: 18, scope: !159)
!162 = !DILocation(line: 133, column: 14, scope: !159)
!163 = !DILocation(line: 133, column: 25, scope: !164)
!164 = distinct !DILexicalBlock(scope: !159, file: !14, line: 133, column: 9)
!165 = !DILocation(line: 133, column: 27, scope: !164)
!166 = !DILocation(line: 133, column: 32, scope: !164)
!167 = !DILocation(line: 133, column: 35, scope: !164)
!168 = !DILocation(line: 0, scope: !164)
!169 = !DILocation(line: 133, column: 9, scope: !159)
!170 = !DILocation(line: 134, column: 21, scope: !171)
!171 = distinct !DILexicalBlock(scope: !164, file: !14, line: 133, column: 67)
!172 = !DILocation(line: 134, column: 13, scope: !171)
!173 = !DILocation(line: 135, column: 13, scope: !171)
!174 = !DILocation(line: 136, column: 9, scope: !171)
!175 = !DILocation(line: 133, column: 63, scope: !164)
!176 = !DILocation(line: 133, column: 9, scope: !164)
!177 = distinct !{!177, !169, !178, !116}
!178 = !DILocation(line: 136, column: 9, scope: !159)
!179 = !DILocalVariable(name: "j", scope: !180, file: !14, line: 137, type: !86)
!180 = distinct !DILexicalBlock(scope: !160, file: !14, line: 137, column: 9)
!181 = !DILocation(line: 137, column: 18, scope: !180)
!182 = !DILocation(line: 137, column: 14, scope: !180)
!183 = !DILocation(line: 137, column: 25, scope: !184)
!184 = distinct !DILexicalBlock(scope: !180, file: !14, line: 137, column: 9)
!185 = !DILocation(line: 137, column: 27, scope: !184)
!186 = !DILocation(line: 137, column: 32, scope: !184)
!187 = !DILocation(line: 137, column: 35, scope: !184)
!188 = !DILocation(line: 0, scope: !184)
!189 = !DILocation(line: 137, column: 9, scope: !180)
!190 = !DILocation(line: 138, column: 21, scope: !191)
!191 = distinct !DILexicalBlock(scope: !184, file: !14, line: 137, column: 67)
!192 = !DILocation(line: 138, column: 13, scope: !191)
!193 = !DILocation(line: 139, column: 9, scope: !191)
!194 = !DILocation(line: 137, column: 63, scope: !184)
!195 = !DILocation(line: 137, column: 9, scope: !184)
!196 = distinct !{!196, !189, !197, !116}
!197 = !DILocation(line: 139, column: 9, scope: !180)
!198 = !DILocation(line: 140, column: 5, scope: !160)
!199 = !DILocation(line: 129, column: 59, scope: !152)
!200 = !DILocation(line: 129, column: 5, scope: !152)
!201 = distinct !{!201, !157, !202, !116}
!202 = !DILocation(line: 140, column: 5, scope: !148)
!203 = !DILocation(line: 141, column: 5, scope: !138)
!204 = distinct !DISubprogram(name: "acquire", scope: !35, file: !35, line: 14, type: !205, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !87)
!205 = !DISubroutineType(types: !206)
!206 = !{null, !46}
!207 = !DILocalVariable(name: "tid", arg: 1, scope: !204, file: !35, line: 14, type: !46)
!208 = !DILocation(line: 14, column: 19, scope: !204)
!209 = !DILocation(line: 16, column: 9, scope: !210)
!210 = distinct !DILexicalBlock(scope: !204, file: !35, line: 16, column: 9)
!211 = !DILocation(line: 16, column: 13, scope: !210)
!212 = !DILocation(line: 16, column: 9, scope: !204)
!213 = !DILocalVariable(name: "acquired", scope: !214, file: !35, line: 18, type: !215)
!214 = distinct !DILexicalBlock(scope: !210, file: !35, line: 16, column: 30)
!215 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !216)
!216 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!217 = !DILocation(line: 18, column: 17, scope: !214)
!218 = !DILocation(line: 18, column: 28, scope: !214)
!219 = !DILocation(line: 19, column: 29, scope: !214)
!220 = !DILocation(line: 19, column: 9, scope: !214)
!221 = !DILocation(line: 23, column: 5, scope: !214)
!222 = !DILocation(line: 24, column: 9, scope: !223)
!223 = distinct !DILexicalBlock(scope: !210, file: !35, line: 23, column: 12)
!224 = !DILocation(line: 26, column: 1, scope: !204)
!225 = distinct !DISubprogram(name: "caslock_tryacquire", scope: !37, file: !37, line: 59, type: !226, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!226 = !DISubroutineType(types: !227)
!227 = !{!215, !228}
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!229 = !DILocalVariable(name: "l", arg: 1, scope: !225, file: !37, line: 59, type: !228)
!230 = !DILocation(line: 59, column: 31, scope: !225)
!231 = !DILocation(line: 61, column: 35, scope: !225)
!232 = !DILocation(line: 61, column: 38, scope: !225)
!233 = !DILocation(line: 61, column: 12, scope: !225)
!234 = !DILocation(line: 61, column: 50, scope: !225)
!235 = !DILocation(line: 61, column: 5, scope: !225)
!236 = distinct !DISubprogram(name: "verification_assume", scope: !237, file: !237, line: 123, type: !238, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!237 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7b349c248d8aa7b62da053a39a09a5cc")
!238 = !DISubroutineType(types: !239)
!239 = !{null, !215}
!240 = !DILocalVariable(name: "condition", arg: 1, scope: !236, file: !237, line: 123, type: !215)
!241 = !DILocation(line: 123, column: 29, scope: !236)
!242 = !DILocation(line: 125, column: 5, scope: !236)
!243 = !DILocation(line: 125, column: 5, scope: !244)
!244 = distinct !DILexicalBlock(scope: !236, file: !237, line: 125, column: 5)
!245 = !DILocation(line: 125, column: 5, scope: !246)
!246 = distinct !DILexicalBlock(scope: !244, file: !237, line: 125, column: 5)
!247 = !DILocation(line: 125, column: 5, scope: !248)
!248 = distinct !DILexicalBlock(scope: !246, file: !237, line: 125, column: 5)
!249 = !DILocation(line: 126, column: 1, scope: !236)
!250 = distinct !DISubprogram(name: "caslock_acquire", scope: !37, file: !37, line: 47, type: !251, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!251 = !DISubroutineType(types: !252)
!252 = !{null, !228}
!253 = !DILocalVariable(name: "l", arg: 1, scope: !250, file: !37, line: 47, type: !228)
!254 = !DILocation(line: 47, column: 28, scope: !250)
!255 = !DILocation(line: 49, column: 33, scope: !250)
!256 = !DILocation(line: 49, column: 36, scope: !250)
!257 = !DILocation(line: 49, column: 5, scope: !250)
!258 = !DILocation(line: 50, column: 1, scope: !250)
!259 = distinct !DISubprogram(name: "release", scope: !35, file: !35, line: 29, type: !205, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !87)
!260 = !DILocalVariable(name: "tid", arg: 1, scope: !259, file: !35, line: 29, type: !46)
!261 = !DILocation(line: 29, column: 19, scope: !259)
!262 = !DILocation(line: 31, column: 5, scope: !259)
!263 = !DILocation(line: 31, column: 5, scope: !264)
!264 = distinct !DILexicalBlock(scope: !259, file: !35, line: 31, column: 5)
!265 = !DILocation(line: 31, column: 5, scope: !266)
!266 = distinct !DILexicalBlock(scope: !264, file: !35, line: 31, column: 5)
!267 = !DILocation(line: 31, column: 5, scope: !268)
!268 = distinct !DILexicalBlock(scope: !266, file: !35, line: 31, column: 5)
!269 = !DILocation(line: 32, column: 5, scope: !259)
!270 = !DILocation(line: 33, column: 1, scope: !259)
!271 = distinct !DISubprogram(name: "caslock_release", scope: !37, file: !37, line: 69, type: !251, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!272 = !DILocalVariable(name: "l", arg: 1, scope: !271, file: !37, line: 69, type: !228)
!273 = !DILocation(line: 69, column: 28, scope: !271)
!274 = !DILocation(line: 71, column: 26, scope: !271)
!275 = !DILocation(line: 71, column: 29, scope: !271)
!276 = !DILocation(line: 71, column: 5, scope: !271)
!277 = !DILocation(line: 72, column: 1, scope: !271)
!278 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !279, file: !279, line: 723, type: !280, scopeLine: 724, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!279 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!280 = !DISubroutineType(types: !281)
!281 = !{!46, !282, !46, !46}
!282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!283 = !DILocalVariable(name: "a", arg: 1, scope: !278, file: !279, line: 723, type: !282)
!284 = !DILocation(line: 723, column: 36, scope: !278)
!285 = !DILocalVariable(name: "e", arg: 2, scope: !278, file: !279, line: 723, type: !46)
!286 = !DILocation(line: 723, column: 49, scope: !278)
!287 = !DILocalVariable(name: "v", arg: 3, scope: !278, file: !279, line: 723, type: !46)
!288 = !DILocation(line: 723, column: 62, scope: !278)
!289 = !DILocalVariable(name: "old", scope: !278, file: !279, line: 725, type: !46)
!290 = !DILocation(line: 725, column: 15, scope: !278)
!291 = !DILocalVariable(name: "tmp", scope: !278, file: !279, line: 726, type: !46)
!292 = !DILocation(line: 726, column: 15, scope: !278)
!293 = !DILocation(line: 739, column: 22, scope: !278)
!294 = !DILocation(line: 739, column: 37, scope: !278)
!295 = !DILocation(line: 739, column: 49, scope: !278)
!296 = !DILocation(line: 739, column: 52, scope: !278)
!297 = !DILocation(line: 727, column: 5, scope: !278)
!298 = !{i64 409717, i64 409732, i64 409747, i64 409779, i64 409812, i64 409831, i64 409871, i64 409899, i64 409918, i64 409933}
!299 = !DILocation(line: 741, column: 12, scope: !278)
!300 = !DILocation(line: 741, column: 5, scope: !278)
!301 = distinct !DISubprogram(name: "vatomic32_await_eq_set_acq", scope: !302, file: !302, line: 7304, type: !280, scopeLine: 7305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!302 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!303 = !DILocalVariable(name: "a", arg: 1, scope: !301, file: !302, line: 7304, type: !282)
!304 = !DILocation(line: 7304, column: 41, scope: !301)
!305 = !DILocalVariable(name: "c", arg: 2, scope: !301, file: !302, line: 7304, type: !46)
!306 = !DILocation(line: 7304, column: 54, scope: !301)
!307 = !DILocalVariable(name: "v", arg: 3, scope: !301, file: !302, line: 7304, type: !46)
!308 = !DILocation(line: 7304, column: 67, scope: !301)
!309 = !DILocation(line: 7306, column: 5, scope: !301)
!310 = !DILocation(line: 7307, column: 38, scope: !311)
!311 = distinct !DILexicalBlock(scope: !301, file: !302, line: 7306, column: 8)
!312 = !DILocation(line: 7307, column: 41, scope: !311)
!313 = !DILocation(line: 7307, column: 15, scope: !311)
!314 = !DILocation(line: 7308, column: 5, scope: !311)
!315 = !DILocation(line: 7308, column: 36, scope: !301)
!316 = !DILocation(line: 7308, column: 39, scope: !301)
!317 = !DILocation(line: 7308, column: 42, scope: !301)
!318 = !DILocation(line: 7308, column: 14, scope: !301)
!319 = !DILocation(line: 7308, column: 48, scope: !301)
!320 = !DILocation(line: 7308, column: 45, scope: !301)
!321 = distinct !{!321, !309, !322, !116}
!322 = !DILocation(line: 7308, column: 49, scope: !301)
!323 = !DILocation(line: 7309, column: 12, scope: !301)
!324 = !DILocation(line: 7309, column: 5, scope: !301)
!325 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !302, file: !302, line: 4407, type: !326, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!326 = !DISubroutineType(types: !327)
!327 = !{!46, !328, !46}
!328 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !329, size: 32)
!329 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !41)
!330 = !DILocalVariable(name: "a", arg: 1, scope: !325, file: !302, line: 4407, type: !328)
!331 = !DILocation(line: 4407, column: 43, scope: !325)
!332 = !DILocalVariable(name: "c", arg: 2, scope: !325, file: !302, line: 4407, type: !46)
!333 = !DILocation(line: 4407, column: 56, scope: !325)
!334 = !DILocalVariable(name: "ret", scope: !325, file: !302, line: 4409, type: !46)
!335 = !DILocation(line: 4409, column: 15, scope: !325)
!336 = !DILocation(line: 4409, column: 21, scope: !325)
!337 = !DILocalVariable(name: "o", scope: !325, file: !302, line: 4410, type: !46)
!338 = !DILocation(line: 4410, column: 15, scope: !325)
!339 = !DILocation(line: 4411, column: 5, scope: !325)
!340 = !DILocation(line: 4412, column: 9, scope: !341)
!341 = distinct !DILexicalBlock(scope: !325, file: !302, line: 4411, column: 52)
!342 = !{i64 2148170474}
!343 = !DILocation(line: 4413, column: 15, scope: !341)
!344 = !DILocation(line: 4413, column: 13, scope: !341)
!345 = distinct !{!345, !339, !346, !116}
!346 = !DILocation(line: 4414, column: 5, scope: !325)
!347 = !DILocation(line: 4415, column: 12, scope: !325)
!348 = !DILocation(line: 4415, column: 5, scope: !325)
!349 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !279, file: !279, line: 111, type: !350, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!350 = !DISubroutineType(types: !351)
!351 = !{!46, !328}
!352 = !DILocalVariable(name: "a", arg: 1, scope: !349, file: !279, line: 111, type: !328)
!353 = !DILocation(line: 111, column: 39, scope: !349)
!354 = !DILocalVariable(name: "val", scope: !349, file: !279, line: 113, type: !46)
!355 = !DILocation(line: 113, column: 15, scope: !349)
!356 = !DILocation(line: 118, column: 19, scope: !349)
!357 = !DILocation(line: 118, column: 22, scope: !349)
!358 = !DILocation(line: 114, column: 5, scope: !349)
!359 = !{i64 392422, i64 392451}
!360 = !DILocation(line: 120, column: 12, scope: !349)
!361 = !DILocation(line: 120, column: 5, scope: !349)
!362 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !279, file: !279, line: 254, type: !363, scopeLine: 255, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!363 = !DISubroutineType(types: !364)
!364 = !{null, !282, !46}
!365 = !DILocalVariable(name: "a", arg: 1, scope: !362, file: !279, line: 254, type: !282)
!366 = !DILocation(line: 254, column: 34, scope: !362)
!367 = !DILocalVariable(name: "v", arg: 2, scope: !362, file: !279, line: 254, type: !46)
!368 = !DILocation(line: 254, column: 47, scope: !362)
!369 = !DILocation(line: 261, column: 19, scope: !362)
!370 = !DILocation(line: 261, column: 31, scope: !362)
!371 = !DILocation(line: 261, column: 34, scope: !362)
!372 = !DILocation(line: 256, column: 5, scope: !362)
!373 = !{i64 396276, i64 396298, i64 396325}
!374 = !DILocation(line: 263, column: 1, scope: !362)
