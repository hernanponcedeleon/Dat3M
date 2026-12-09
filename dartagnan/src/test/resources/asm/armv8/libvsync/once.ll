; ModuleID = '/opt/libvsync/verify/thread/once.c'
source_filename = "/opt/libvsync/verify/thread/once.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.vatomic32_s = type { i32 }
%struct.run_info_t = type { i64, i64, i8, ptr }
%struct.cpu_set_t = type { [16 x i64] }

@g_once = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !0
@g_winner = dso_local global i64 0, align 8, !dbg !43
@.str = private unnamed_addr constant [14 x i8] c"g_winner != 0\00", align 1, !dbg !46
@.str.1 = private unnamed_addr constant [35 x i8] c"/opt/libvsync/verify/thread/once.c\00", align 1, !dbg !52
@__PRETTY_FUNCTION__.verification_once_cb = private unnamed_addr constant [35 x i8] c"void *verification_once_cb(void *)\00", align 1, !dbg !57
@.str.2 = private unnamed_addr constant [9 x i8] c"tid != 0\00", align 1, !dbg !61
@__PRETTY_FUNCTION__.run = private unnamed_addr constant [18 x i8] c"void *run(void *)\00", align 1, !dbg !66
@.str.3 = private unnamed_addr constant [30 x i8] c"tid == (vsize_t)(vuintptr_t)r\00", align 1, !dbg !71
@.str.4 = private unnamed_addr constant [16 x i8] c"g_winner == tid\00", align 1, !dbg !76
@.str.5 = private unnamed_addr constant [16 x i8] c"g_winner != tid\00", align 1, !dbg !81
@.str.6 = private unnamed_addr constant [18 x i8] c"futex_wake failed\00", align 1, !dbg !83
@.str.7 = private unnamed_addr constant [18 x i8] c"futex_wait failed\00", align 1, !dbg !87
@g_go = internal global %struct.vatomic32_s zeroinitializer, align 4, !dbg !101
@.str.8 = private unnamed_addr constant [30 x i8] c"0 && \22failed to set affinity\22\00", align 1, !dbg !89
@.str.9 = private unnamed_addr constant [50 x i8] c"/opt/libvsync/test/include/test/thread_launcher.h\00", align 1, !dbg !91
@__PRETTY_FUNCTION__.set_cpu_affinity = private unnamed_addr constant [31 x i8] c"void set_cpu_affinity(vsize_t)\00", align 1, !dbg !96

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @verification_once_cb(ptr noundef %0) #0 !dbg !118 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !120, !DIExpression(), !121)
  %3 = load ptr, ptr %2, align 8, !dbg !122
  %4 = ptrtoint ptr %3 to i64, !dbg !123
  store i64 %4, ptr @g_winner, align 8, !dbg !124
  %5 = load i64, ptr @g_winner, align 8, !dbg !125
  %6 = icmp ne i64 %5, 0, !dbg !125
  br i1 %6, label %7, label %8, !dbg !128

7:                                                ; preds = %1
  br label %9, !dbg !128

8:                                                ; preds = %1
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 21, ptr noundef @__PRETTY_FUNCTION__.verification_once_cb) #9, !dbg !125
  unreachable, !dbg !125

9:                                                ; preds = %7
  %10 = load ptr, ptr %2, align 8, !dbg !129
  ret ptr %10, !dbg !130
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !131 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !132, !DIExpression(), !133)
    #dbg_declare(ptr %3, !134, !DIExpression(), !135)
  %5 = load ptr, ptr %2, align 8, !dbg !136
  %6 = ptrtoint ptr %5 to i64, !dbg !137
  %7 = add i64 %6, 1, !dbg !138
  store i64 %7, ptr %3, align 8, !dbg !135
  %8 = load i64, ptr %3, align 8, !dbg !139
  %9 = icmp ne i64 %8, 0, !dbg !139
  br i1 %9, label %10, label %11, !dbg !142

10:                                               ; preds = %1
  br label %12, !dbg !142

11:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 29, ptr noundef @__PRETTY_FUNCTION__.run) #9, !dbg !139
  unreachable, !dbg !139

12:                                               ; preds = %10
    #dbg_declare(ptr %4, !143, !DIExpression(), !144)
  %13 = load i64, ptr %3, align 8, !dbg !145
  %14 = inttoptr i64 %13 to ptr, !dbg !146
  %15 = call ptr @vonce_call(ptr noundef @g_once, ptr noundef @verification_once_cb, ptr noundef %14), !dbg !147
  store ptr %15, ptr %4, align 8, !dbg !144
  %16 = load ptr, ptr %4, align 8, !dbg !148
  %17 = icmp ne ptr %16, null, !dbg !150
  br i1 %17, label %18, label %32, !dbg !151

18:                                               ; preds = %12
  %19 = load i64, ptr %3, align 8, !dbg !152
  %20 = load ptr, ptr %4, align 8, !dbg !152
  %21 = ptrtoint ptr %20 to i64, !dbg !152
  %22 = icmp eq i64 %19, %21, !dbg !152
  br i1 %22, label %23, label %24, !dbg !156

23:                                               ; preds = %18
  br label %25, !dbg !156

24:                                               ; preds = %18
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 36, ptr noundef @__PRETTY_FUNCTION__.run) #9, !dbg !152
  unreachable, !dbg !152

25:                                               ; preds = %23
  %26 = load i64, ptr @g_winner, align 8, !dbg !157
  %27 = load i64, ptr %3, align 8, !dbg !157
  %28 = icmp eq i64 %26, %27, !dbg !157
  br i1 %28, label %29, label %30, !dbg !160

29:                                               ; preds = %25
  br label %31, !dbg !160

30:                                               ; preds = %25
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 37, ptr noundef @__PRETTY_FUNCTION__.run) #9, !dbg !157
  unreachable, !dbg !157

31:                                               ; preds = %29
  br label %39, !dbg !161

32:                                               ; preds = %12
  %33 = load i64, ptr @g_winner, align 8, !dbg !162
  %34 = load i64, ptr %3, align 8, !dbg !162
  %35 = icmp ne i64 %33, %34, !dbg !162
  br i1 %35, label %36, label %37, !dbg !166

36:                                               ; preds = %32
  br label %38, !dbg !166

37:                                               ; preds = %32
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.1, i32 noundef 40, ptr noundef @__PRETTY_FUNCTION__.run) #9, !dbg !162
  unreachable, !dbg !162

38:                                               ; preds = %36
  br label %39

39:                                               ; preds = %38, %31
  ret ptr null, !dbg !167
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vonce_call(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !168 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !173, !DIExpression(), !174)
  store ptr %1, ptr %6, align 8
    #dbg_declare(ptr %6, !175, !DIExpression(), !176)
  store ptr %2, ptr %7, align 8
    #dbg_declare(ptr %7, !177, !DIExpression(), !178)
    #dbg_declare(ptr %8, !179, !DIExpression(), !180)
  store ptr null, ptr %8, align 8, !dbg !180
    #dbg_declare(ptr %9, !181, !DIExpression(), !182)
  store i32 0, ptr %9, align 4, !dbg !182
  %10 = load ptr, ptr %5, align 8, !dbg !183
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !185
  %12 = icmp eq i32 %11, 2, !dbg !186
  br i1 %12, label %13, label %14, !dbg !187

13:                                               ; preds = %3
  store ptr null, ptr %4, align 8, !dbg !188
  br label %36, !dbg !188

14:                                               ; preds = %3
  %15 = load ptr, ptr %5, align 8, !dbg !190
  %16 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %15, i32 noundef 0, i32 noundef 1), !dbg !191
  store i32 %16, ptr %9, align 4, !dbg !192
  %17 = load i32, ptr %9, align 4, !dbg !193
  %18 = icmp eq i32 %17, 0, !dbg !195
  br i1 %18, label %19, label %26, !dbg !196

19:                                               ; preds = %14
  %20 = load ptr, ptr %6, align 8, !dbg !197
  %21 = load ptr, ptr %7, align 8, !dbg !199
  %22 = call ptr %20(ptr noundef %21), !dbg !197
  store ptr %22, ptr %8, align 8, !dbg !200
  %23 = load ptr, ptr %5, align 8, !dbg !201
  call void @vatomic32_write_rel(ptr noundef %23, i32 noundef 2), !dbg !202
  %24 = load ptr, ptr %5, align 8, !dbg !203
  call void @vfutex_wake(ptr noundef %24, i32 noundef 2147483647), !dbg !204
  %25 = load ptr, ptr %8, align 8, !dbg !205
  store ptr %25, ptr %4, align 8, !dbg !206
  br label %36, !dbg !206

26:                                               ; preds = %14
  br label %27, !dbg !207

27:                                               ; preds = %30, %26
  %28 = load i32, ptr %9, align 4, !dbg !208
  %29 = icmp eq i32 %28, 1, !dbg !209
  br i1 %29, label %30, label %34, !dbg !207

30:                                               ; preds = %27
  %31 = load ptr, ptr %5, align 8, !dbg !210
  call void @vfutex_wait(ptr noundef %31, i32 noundef 1), !dbg !212
  %32 = load ptr, ptr %5, align 8, !dbg !213
  %33 = call i32 @vatomic32_read_acq(ptr noundef %32), !dbg !214
  store i32 %33, ptr %9, align 4, !dbg !215
  br label %27, !dbg !207, !llvm.loop !216

34:                                               ; preds = %27
  %35 = load ptr, ptr %8, align 8, !dbg !219
  store ptr %35, ptr %4, align 8, !dbg !220
  br label %36, !dbg !220

36:                                               ; preds = %34, %19, %13
  %37 = load ptr, ptr %4, align 8, !dbg !221
  ret ptr %37, !dbg !221
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !222 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @launch_threads(i64 noundef 4, ptr noundef @run), !dbg !225
  ret i32 0, !dbg !226
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @launch_threads(i64 noundef %0, ptr noundef %1) #0 !dbg !227 {
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i64 %0, ptr %3, align 8
    #dbg_declare(ptr %3, !230, !DIExpression(), !231)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !232, !DIExpression(), !233)
    #dbg_declare(ptr %5, !234, !DIExpression(), !235)
  %6 = load i64, ptr %3, align 8, !dbg !236
  %7 = mul i64 32, %6, !dbg !237
  %8 = call noalias ptr @malloc(i64 noundef %7) #10, !dbg !238
  store ptr %8, ptr %5, align 8, !dbg !235
  %9 = load ptr, ptr %5, align 8, !dbg !239
  %10 = load i64, ptr %3, align 8, !dbg !240
  %11 = load ptr, ptr %4, align 8, !dbg !241
  call void @create_threads(ptr noundef %9, i64 noundef %10, ptr noundef %11, i1 noundef true), !dbg !242
  %12 = load ptr, ptr %5, align 8, !dbg !243
  %13 = load i64, ptr %3, align 8, !dbg !244
  call void @await_threads(ptr noundef %12, i64 noundef %13), !dbg !245
  %14 = load ptr, ptr %5, align 8, !dbg !246
  call void @free(ptr noundef %14) #11, !dbg !247
  ret void, !dbg !248
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !249 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !255, !DIExpression(), !256)
    #dbg_declare(ptr %3, !257, !DIExpression(), !258)
  %4 = load ptr, ptr %2, align 8, !dbg !259
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !260
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #11, !dbg !261, !srcloc !262
  store i32 %6, ptr %3, align 4, !dbg !261
  %7 = load i32, ptr %3, align 4, !dbg !263
  ret i32 %7, !dbg !264
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !265 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !270, !DIExpression(), !271)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !272, !DIExpression(), !273)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !274, !DIExpression(), !275)
    #dbg_declare(ptr %7, !276, !DIExpression(), !277)
    #dbg_declare(ptr %8, !278, !DIExpression(), !279)
  %9 = load i32, ptr %6, align 4, !dbg !280
  %10 = load i32, ptr %5, align 4, !dbg !281
  %11 = load ptr, ptr %4, align 8, !dbg !282
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !283
  %13 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldaxr ${0:w}, $4\0Acmp ${0:w}, ${3:w}\0Ab.ne 2f\0Astxr  ${1:w}, ${2:w}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #11, !dbg !284, !srcloc !285
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !284
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !284
  store i32 %14, ptr %7, align 4, !dbg !284
  store i32 %15, ptr %8, align 4, !dbg !284
  %16 = load i32, ptr %7, align 4, !dbg !286
  ret i32 %16, !dbg !287
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !288 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !291, !DIExpression(), !292)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !293, !DIExpression(), !294)
  %5 = load i32, ptr %4, align 4, !dbg !295
  %6 = load ptr, ptr %3, align 8, !dbg !296
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !297
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #11, !dbg !298, !srcloc !299
  ret void, !dbg !300
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vfutex_wake(ptr noundef %0, i32 noundef %1) #0 !dbg !301 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !302, !DIExpression(), !303)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !304, !DIExpression(), !305)
    #dbg_declare(ptr %5, !306, !DIExpression(), !308)
  store i64 0, ptr %5, align 8, !dbg !308
  %6 = load ptr, ptr %3, align 8, !dbg !309
  %7 = load i32, ptr %4, align 4, !dbg !310
  %8 = call i64 @_vfutex_call(ptr noundef %6, i32 noundef 1, i32 noundef %7), !dbg !311
  store i64 %8, ptr %5, align 8, !dbg !312
  %9 = load i64, ptr %5, align 8, !dbg !313
  %10 = icmp eq i64 %9, -1, !dbg !315
  br i1 %10, label %11, label %12, !dbg !316

11:                                               ; preds = %2
  call void @perror(ptr noundef @.str.6) #12, !dbg !317
  call void @exit(i32 noundef 1) #13, !dbg !319
  unreachable, !dbg !319

12:                                               ; preds = %2
  ret void, !dbg !320
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vfutex_wait(ptr noundef %0, i32 noundef %1) #0 !dbg !321 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !322, !DIExpression(), !323)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !324, !DIExpression(), !325)
    #dbg_declare(ptr %5, !326, !DIExpression(), !327)
  store i64 0, ptr %5, align 8, !dbg !327
  %6 = load ptr, ptr %3, align 8, !dbg !328
  %7 = load i32, ptr %4, align 4, !dbg !329
  %8 = call i64 @_vfutex_call(ptr noundef %6, i32 noundef 0, i32 noundef %7), !dbg !330
  store i64 %8, ptr %5, align 8, !dbg !331
  %9 = load i64, ptr %5, align 8, !dbg !332
  %10 = icmp eq i64 %9, -1, !dbg !334
  br i1 %10, label %11, label %16, !dbg !335

11:                                               ; preds = %2
  %12 = call ptr @__errno_location() #14, !dbg !336
  %13 = load i32, ptr %12, align 4, !dbg !336
  %14 = icmp eq i32 %13, 11, !dbg !337
  br i1 %14, label %15, label %16, !dbg !338

15:                                               ; preds = %11
  br label %24, !dbg !339

16:                                               ; preds = %11, %2
  %17 = load i64, ptr %5, align 8, !dbg !341
  %18 = icmp eq i64 %17, -1, !dbg !343
  br i1 %18, label %19, label %24, !dbg !344

19:                                               ; preds = %16
  %20 = call ptr @__errno_location() #14, !dbg !345
  %21 = load i32, ptr %20, align 4, !dbg !345
  %22 = icmp ne i32 %21, 11, !dbg !346
  br i1 %22, label %23, label %24, !dbg !347

23:                                               ; preds = %19
  call void @perror(ptr noundef @.str.7) #12, !dbg !348
  call void @exit(i32 noundef 1) #13, !dbg !350
  unreachable, !dbg !350

24:                                               ; preds = %15, %19, %16
  ret void, !dbg !351
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @_vfutex_call(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !352 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !355, !DIExpression(), !356)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !357, !DIExpression(), !358)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !359, !DIExpression(), !360)
  %7 = load ptr, ptr %4, align 8, !dbg !361
  %8 = load i32, ptr %5, align 4, !dbg !362
  %9 = load i32, ptr %6, align 4, !dbg !363
  %10 = call i64 (i64, ...) @syscall(i64 noundef 98, ptr noundef %7, i32 noundef %8, i32 noundef %9, ptr noundef null, ptr noundef null, i32 noundef 0) #11, !dbg !364
  ret i64 %10, !dbg !365
}

; Function Attrs: cold
declare void @perror(ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #3

; Function Attrs: nounwind
declare i64 @syscall(i64 noundef, ...) #4

; Function Attrs: nounwind willreturn memory(none)
declare ptr @__errno_location() #5

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #6

; Function Attrs: noinline nounwind optnone uwtable
define internal void @create_threads(ptr noundef %0, i64 noundef %1, ptr noundef %2, i1 noundef %3) #0 !dbg !366 {
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i8, align 1
  %9 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !369, !DIExpression(), !370)
  store i64 %1, ptr %6, align 8
    #dbg_declare(ptr %6, !371, !DIExpression(), !372)
  store ptr %2, ptr %7, align 8
    #dbg_declare(ptr %7, !373, !DIExpression(), !374)
  %10 = zext i1 %3 to i8
  store i8 %10, ptr %8, align 1
    #dbg_declare(ptr %8, !375, !DIExpression(), !376)
    #dbg_declare(ptr %9, !377, !DIExpression(), !378)
  store i64 0, ptr %9, align 8, !dbg !378
  store i64 0, ptr %9, align 8, !dbg !379
  br label %11, !dbg !381

11:                                               ; preds = %41, %4
  %12 = load i64, ptr %9, align 8, !dbg !382
  %13 = load i64, ptr %6, align 8, !dbg !384
  %14 = icmp ult i64 %12, %13, !dbg !385
  br i1 %14, label %15, label %44, !dbg !386

15:                                               ; preds = %11
  %16 = load i64, ptr %9, align 8, !dbg !387
  %17 = load ptr, ptr %5, align 8, !dbg !389
  %18 = load i64, ptr %9, align 8, !dbg !390
  %19 = getelementptr inbounds %struct.run_info_t, ptr %17, i64 %18, !dbg !389
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 1, !dbg !391
  store i64 %16, ptr %20, align 8, !dbg !392
  %21 = load ptr, ptr %7, align 8, !dbg !393
  %22 = load ptr, ptr %5, align 8, !dbg !394
  %23 = load i64, ptr %9, align 8, !dbg !395
  %24 = getelementptr inbounds %struct.run_info_t, ptr %22, i64 %23, !dbg !394
  %25 = getelementptr inbounds %struct.run_info_t, ptr %24, i32 0, i32 3, !dbg !396
  store ptr %21, ptr %25, align 8, !dbg !397
  %26 = load i8, ptr %8, align 1, !dbg !398
  %27 = trunc i8 %26 to i1, !dbg !398
  %28 = load ptr, ptr %5, align 8, !dbg !399
  %29 = load i64, ptr %9, align 8, !dbg !400
  %30 = getelementptr inbounds %struct.run_info_t, ptr %28, i64 %29, !dbg !399
  %31 = getelementptr inbounds %struct.run_info_t, ptr %30, i32 0, i32 2, !dbg !401
  %32 = zext i1 %27 to i8, !dbg !402
  store i8 %32, ptr %31, align 8, !dbg !402
  %33 = load ptr, ptr %5, align 8, !dbg !403
  %34 = load i64, ptr %9, align 8, !dbg !404
  %35 = getelementptr inbounds %struct.run_info_t, ptr %33, i64 %34, !dbg !403
  %36 = getelementptr inbounds %struct.run_info_t, ptr %35, i32 0, i32 0, !dbg !405
  %37 = load ptr, ptr %5, align 8, !dbg !406
  %38 = load i64, ptr %9, align 8, !dbg !407
  %39 = getelementptr inbounds %struct.run_info_t, ptr %37, i64 %38, !dbg !406
  %40 = call i32 @pthread_create(ptr noundef %36, ptr noundef null, ptr noundef @common_run, ptr noundef %39) #11, !dbg !408
  br label %41, !dbg !409

41:                                               ; preds = %15
  %42 = load i64, ptr %9, align 8, !dbg !410
  %43 = add i64 %42, 1, !dbg !410
  store i64 %43, ptr %9, align 8, !dbg !410
  br label %11, !dbg !411, !llvm.loop !412

44:                                               ; preds = %11
  call void @vatomic32_write(ptr noundef @g_go, i32 noundef 1), !dbg !414
  ret void, !dbg !415
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @await_threads(ptr noundef %0, i64 noundef %1) #0 !dbg !416 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !419, !DIExpression(), !420)
  store i64 %1, ptr %4, align 8
    #dbg_declare(ptr %4, !421, !DIExpression(), !422)
    #dbg_declare(ptr %5, !423, !DIExpression(), !424)
  store i64 0, ptr %5, align 8, !dbg !424
  store i64 0, ptr %5, align 8, !dbg !425
  br label %6, !dbg !427

6:                                                ; preds = %17, %2
  %7 = load i64, ptr %5, align 8, !dbg !428
  %8 = load i64, ptr %4, align 8, !dbg !430
  %9 = icmp ult i64 %7, %8, !dbg !431
  br i1 %9, label %10, label %20, !dbg !432

10:                                               ; preds = %6
  %11 = load ptr, ptr %3, align 8, !dbg !433
  %12 = load i64, ptr %5, align 8, !dbg !435
  %13 = getelementptr inbounds %struct.run_info_t, ptr %11, i64 %12, !dbg !433
  %14 = getelementptr inbounds %struct.run_info_t, ptr %13, i32 0, i32 0, !dbg !436
  %15 = load i64, ptr %14, align 8, !dbg !436
  %16 = call i32 @pthread_join(i64 noundef %15, ptr noundef null), !dbg !437
  br label %17, !dbg !438

17:                                               ; preds = %10
  %18 = load i64, ptr %5, align 8, !dbg !439
  %19 = add i64 %18, 1, !dbg !439
  store i64 %19, ptr %5, align 8, !dbg !439
  br label %6, !dbg !440, !llvm.loop !441

20:                                               ; preds = %6
  ret void, !dbg !443
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #4

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @common_run(ptr noundef %0) #0 !dbg !444 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !445, !DIExpression(), !446)
    #dbg_declare(ptr %3, !447, !DIExpression(), !448)
  %4 = load ptr, ptr %2, align 8, !dbg !449
  store ptr %4, ptr %3, align 8, !dbg !448
  %5 = load ptr, ptr %3, align 8, !dbg !450
  %6 = getelementptr inbounds %struct.run_info_t, ptr %5, i32 0, i32 2, !dbg !452
  %7 = load i8, ptr %6, align 8, !dbg !452
  %8 = trunc i8 %7 to i1, !dbg !452
  br i1 %8, label %9, label %13, !dbg !453

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8, !dbg !454
  %11 = getelementptr inbounds %struct.run_info_t, ptr %10, i32 0, i32 1, !dbg !455
  %12 = load i64, ptr %11, align 8, !dbg !455
  call void @set_cpu_affinity(i64 noundef %12), !dbg !456
  br label %13, !dbg !456

13:                                               ; preds = %9, %1
  br label %14, !dbg !457

14:                                               ; preds = %17, %13
  %15 = call i32 @vatomic32_read(ptr noundef @g_go), !dbg !457
  %16 = icmp eq i32 %15, 0, !dbg !457
  br i1 %16, label %17, label %18, !dbg !457

17:                                               ; preds = %14
  br label %14, !dbg !457, !llvm.loop !458

18:                                               ; preds = %14
  %19 = load ptr, ptr %3, align 8, !dbg !460
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 3, !dbg !461
  %21 = load ptr, ptr %20, align 8, !dbg !461
  %22 = load ptr, ptr %3, align 8, !dbg !462
  %23 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 0, i32 1, !dbg !463
  %24 = load i64, ptr %23, align 8, !dbg !463
  %25 = inttoptr i64 %24 to ptr, !dbg !464
  %26 = call ptr %21(ptr noundef %25), !dbg !460
  ret ptr %26, !dbg !465
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !466 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !467, !DIExpression(), !468)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !469, !DIExpression(), !470)
  %5 = load i32, ptr %4, align 4, !dbg !471
  %6 = load ptr, ptr %3, align 8, !dbg !472
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !473
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #11, !dbg !474, !srcloc !475
  ret void, !dbg !476
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @set_cpu_affinity(i64 noundef %0) #0 !dbg !477 {
  %2 = alloca i64, align 8
  %3 = alloca i32, align 4
  %4 = alloca %struct.cpu_set_t, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
    #dbg_declare(ptr %2, !480, !DIExpression(), !481)
    #dbg_declare(ptr %3, !482, !DIExpression(), !483)
  %8 = call i32 @get_nprocs() #11, !dbg !484
  store i32 %8, ptr %3, align 4, !dbg !483
    #dbg_declare(ptr %4, !485, !DIExpression(), !491)
  br label %9, !dbg !492

9:                                                ; preds = %1
  call void @llvm.memset.p0.i64(ptr align 8 %4, i8 0, i64 128, i1 false), !dbg !492
  br label %10, !dbg !492

10:                                               ; preds = %9
    #dbg_declare(ptr %5, !493, !DIExpression(), !494)
  %11 = load i64, ptr %2, align 8, !dbg !495
  %12 = load i32, ptr %3, align 4, !dbg !496
  %13 = zext i32 %12 to i64, !dbg !497
  %14 = urem i64 %11, %13, !dbg !498
  store i64 %14, ptr %5, align 8, !dbg !494
    #dbg_declare(ptr %6, !499, !DIExpression(), !501)
  %15 = load i64, ptr %5, align 8, !dbg !501
  store i64 %15, ptr %6, align 8, !dbg !501
  %16 = load i64, ptr %6, align 8, !dbg !501
  %17 = udiv i64 %16, 8, !dbg !501
  %18 = icmp ult i64 %17, 128, !dbg !501
  br i1 %18, label %19, label %30, !dbg !501

19:                                               ; preds = %10
  %20 = load i64, ptr %6, align 8, !dbg !501
  %21 = urem i64 %20, 64, !dbg !501
  %22 = shl i64 1, %21, !dbg !501
  %23 = getelementptr inbounds %struct.cpu_set_t, ptr %4, i32 0, i32 0, !dbg !501
  %24 = getelementptr inbounds [16 x i64], ptr %23, i64 0, i64 0, !dbg !501
  %25 = load i64, ptr %6, align 8, !dbg !501
  %26 = udiv i64 %25, 64, !dbg !501
  %27 = getelementptr inbounds i64, ptr %24, i64 %26, !dbg !501
  %28 = load i64, ptr %27, align 8, !dbg !501
  %29 = or i64 %28, %22, !dbg !501
  store i64 %29, ptr %27, align 8, !dbg !501
  br label %31, !dbg !501

30:                                               ; preds = %10
  br label %31, !dbg !501

31:                                               ; preds = %30, %19
  %32 = phi i64 [ %29, %19 ], [ 0, %30 ], !dbg !501
  store i64 %32, ptr %7, align 8, !dbg !501
  %33 = load i64, ptr %7, align 8, !dbg !501
  %34 = call i32 @sched_setaffinity(i32 noundef 0, i64 noundef 128, ptr noundef %4) #11, !dbg !502
  %35 = icmp slt i32 %34, 0, !dbg !504
  br i1 %35, label %36, label %37, !dbg !505

36:                                               ; preds = %31
  call void @__assert_fail(ptr noundef @.str.8, ptr noundef @.str.9, i32 noundef 83, ptr noundef @__PRETTY_FUNCTION__.set_cpu_affinity) #9, !dbg !506
  unreachable, !dbg !506

37:                                               ; preds = %31
  ret void, !dbg !510
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read(ptr noundef %0) #0 !dbg !511 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !512, !DIExpression(), !513)
    #dbg_declare(ptr %3, !514, !DIExpression(), !515)
  %4 = load ptr, ptr %2, align 8, !dbg !516
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !517
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #11, !dbg !518, !srcloc !519
  store i32 %6, ptr %3, align 4, !dbg !518
  %7 = load i32, ptr %3, align 4, !dbg !520
  ret i32 %7, !dbg !521
}

; Function Attrs: nounwind
declare i32 @get_nprocs() #4

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #7

; Function Attrs: nounwind
declare i32 @sched_setaffinity(i32 noundef, i64 noundef, ptr noundef) #4

declare i32 @pthread_join(i64 noundef, ptr noundef) #8

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { cold "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { nounwind willreturn memory(none) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #6 = { nounwind allocsize(0) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #7 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #8 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #9 = { cold noreturn nounwind }
attributes #10 = { nounwind allocsize(0) }
attributes #11 = { nounwind }
attributes #12 = { cold }
attributes #13 = { noreturn nounwind }
attributes #14 = { nounwind willreturn memory(none) }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!110, !111, !112, !113, !114, !115, !116}
!llvm.ident = !{!117}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_once", scope: !2, file: !45, line: 14, type: !108, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !42, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/verify/thread/once.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "8c3ac83afdeb953215766b08181562d4")
!4 = !{!5, !10, !13, !14, !15, !16, !33, !39, !41}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !6, line: 51, baseType: !7)
!6 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !8, line: 18, baseType: !9)
!8 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!9 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !6, line: 45, baseType: !11)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !12, line: 79, baseType: !9)
!12 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "run_info_t", file: !18, line: 46, baseType: !19)
!18 = !DIFile(filename: "libvsync/test/include/test/thread_launcher.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6c0e764b4717a6c250de9f7099604c45")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !18, line: 41, size: 256, elements: !20)
!20 = !{!21, !24, !25, !28}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !19, file: !18, line: 42, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !23, line: 27, baseType: !9)
!23 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!24 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !19, file: !18, line: 43, baseType: !5, size: 64, offset: 64)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "assign_me_to_core", scope: !19, file: !18, line: 44, baseType: !26, size: 8, offset: 128)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !6, line: 52, baseType: !27)
!27 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "run_fun", scope: !19, file: !18, line: 45, baseType: !29, size: 64, offset: 192)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "thread_fun_t", file: !18, line: 39, baseType: !30)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!31 = !DISubroutineType(types: !32)
!32 = !{!13, !13}
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !6, line: 43, baseType: !34)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !35, line: 26, baseType: !36)
!35 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !37, line: 42, baseType: !38)
!37 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!38 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "__cpu_mask", file: !40, line: 32, baseType: !9)
!40 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/cpu-set.h", directory: "", checksumkind: CSK_MD5, checksum: "17a7545349332700080c44ecb63c5e96")
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!42 = !{!0, !43, !46, !52, !57, !61, !66, !71, !76, !81, !83, !87, !89, !91, !96, !101}
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(name: "g_winner", scope: !2, file: !45, line: 15, type: !5, isLocal: false, isDefinition: true)
!45 = !DIFile(filename: "libvsync/verify/thread/once.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "8c3ac83afdeb953215766b08181562d4")
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !45, line: 21, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 112, elements: !50)
!49 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!50 = !{!51}
!51 = !DISubrange(count: 14)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !45, line: 21, type: !54, isLocal: true, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 280, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 35)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !45, line: 21, type: !59, isLocal: true, isDefinition: true)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 280, elements: !55)
!60 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !49)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !45, line: 29, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 72, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 9)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !45, line: 29, type: !68, isLocal: true, isDefinition: true)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 144, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 18)
!71 = !DIGlobalVariableExpression(var: !72, expr: !DIExpression())
!72 = distinct !DIGlobalVariable(scope: null, file: !45, line: 36, type: !73, isLocal: true, isDefinition: true)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 240, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 30)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(scope: null, file: !45, line: 37, type: !78, isLocal: true, isDefinition: true)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 128, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 16)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !45, line: 40, type: !78, isLocal: true, isDefinition: true)
!83 = !DIGlobalVariableExpression(var: !84, expr: !DIExpression())
!84 = distinct !DIGlobalVariable(scope: null, file: !85, line: 74, type: !86, isLocal: true, isDefinition: true)
!85 = !DIFile(filename: "libvsync/include/vsync/thread/internal/futex.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "2645bce9ef3727b31a9bbd7f439ca28b")
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 144, elements: !69)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !85, line: 63, type: !86, isLocal: true, isDefinition: true)
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(scope: null, file: !18, line: 83, type: !73, isLocal: true, isDefinition: true)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(scope: null, file: !18, line: 83, type: !93, isLocal: true, isDefinition: true)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 400, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 50)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !18, line: 83, type: !98, isLocal: true, isDefinition: true)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 248, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 31)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(name: "g_go", scope: !2, file: !18, line: 33, type: !103, isLocal: true, isDefinition: true)
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !104, line: 35, baseType: !105)
!104 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !104, line: 33, size: 32, align: 32, elements: !106)
!106 = !{!107}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !105, file: !104, line: 34, baseType: !33, size: 32)
!108 = !DIDerivedType(tag: DW_TAG_typedef, name: "vonce_t", file: !109, line: 26, baseType: !103)
!109 = !DIFile(filename: "libvsync/include/vsync/thread/once.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d5fca0cd13ce5ab0b3d639692d0f1d7a")
!110 = !{i32 7, !"Dwarf Version", i32 5}
!111 = !{i32 2, !"Debug Info Version", i32 3}
!112 = !{i32 1, !"wchar_size", i32 4}
!113 = !{i32 8, !"PIC Level", i32 2}
!114 = !{i32 7, !"PIE Level", i32 2}
!115 = !{i32 7, !"uwtable", i32 2}
!116 = !{i32 7, !"frame-pointer", i32 1}
!117 = !{!"Debian clang version 19.1.7 (3+b1)"}
!118 = distinct !DISubprogram(name: "verification_once_cb", scope: !45, file: !45, line: 18, type: !31, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!119 = !{}
!120 = !DILocalVariable(name: "arg", arg: 1, scope: !118, file: !45, line: 18, type: !13)
!121 = !DILocation(line: 18, column: 28, scope: !118)
!122 = !DILocation(line: 20, column: 37, scope: !118)
!123 = !DILocation(line: 20, column: 25, scope: !118)
!124 = !DILocation(line: 20, column: 14, scope: !118)
!125 = !DILocation(line: 21, column: 5, scope: !126)
!126 = distinct !DILexicalBlock(scope: !127, file: !45, line: 21, column: 5)
!127 = distinct !DILexicalBlock(scope: !118, file: !45, line: 21, column: 5)
!128 = !DILocation(line: 21, column: 5, scope: !127)
!129 = !DILocation(line: 22, column: 12, scope: !118)
!130 = !DILocation(line: 22, column: 5, scope: !118)
!131 = distinct !DISubprogram(name: "run", scope: !45, file: !45, line: 26, type: !31, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!132 = !DILocalVariable(name: "arg", arg: 1, scope: !131, file: !45, line: 26, type: !13)
!133 = !DILocation(line: 26, column: 11, scope: !131)
!134 = !DILocalVariable(name: "tid", scope: !131, file: !45, line: 28, type: !5)
!135 = !DILocation(line: 28, column: 13, scope: !131)
!136 = !DILocation(line: 28, column: 41, scope: !131)
!137 = !DILocation(line: 28, column: 29, scope: !131)
!138 = !DILocation(line: 28, column: 46, scope: !131)
!139 = !DILocation(line: 29, column: 5, scope: !140)
!140 = distinct !DILexicalBlock(scope: !141, file: !45, line: 29, column: 5)
!141 = distinct !DILexicalBlock(scope: !131, file: !45, line: 29, column: 5)
!142 = !DILocation(line: 29, column: 5, scope: !141)
!143 = !DILocalVariable(name: "r", scope: !131, file: !45, line: 31, type: !13)
!144 = !DILocation(line: 31, column: 11, scope: !131)
!145 = !DILocation(line: 32, column: 71, scope: !131)
!146 = !DILocation(line: 32, column: 51, scope: !131)
!147 = !DILocation(line: 32, column: 9, scope: !131)
!148 = !DILocation(line: 34, column: 9, scope: !149)
!149 = distinct !DILexicalBlock(scope: !131, file: !45, line: 34, column: 9)
!150 = !DILocation(line: 34, column: 11, scope: !149)
!151 = !DILocation(line: 34, column: 9, scope: !131)
!152 = !DILocation(line: 36, column: 9, scope: !153)
!153 = distinct !DILexicalBlock(scope: !154, file: !45, line: 36, column: 9)
!154 = distinct !DILexicalBlock(scope: !155, file: !45, line: 36, column: 9)
!155 = distinct !DILexicalBlock(scope: !149, file: !45, line: 34, column: 20)
!156 = !DILocation(line: 36, column: 9, scope: !154)
!157 = !DILocation(line: 37, column: 9, scope: !158)
!158 = distinct !DILexicalBlock(scope: !159, file: !45, line: 37, column: 9)
!159 = distinct !DILexicalBlock(scope: !155, file: !45, line: 37, column: 9)
!160 = !DILocation(line: 37, column: 9, scope: !159)
!161 = !DILocation(line: 38, column: 5, scope: !155)
!162 = !DILocation(line: 40, column: 9, scope: !163)
!163 = distinct !DILexicalBlock(scope: !164, file: !45, line: 40, column: 9)
!164 = distinct !DILexicalBlock(scope: !165, file: !45, line: 40, column: 9)
!165 = distinct !DILexicalBlock(scope: !149, file: !45, line: 38, column: 12)
!166 = !DILocation(line: 40, column: 9, scope: !164)
!167 = !DILocation(line: 42, column: 5, scope: !131)
!168 = distinct !DISubprogram(name: "vonce_call", scope: !109, file: !109, line: 53, type: !169, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!169 = !DISubroutineType(types: !170)
!170 = !{!13, !171, !172, !13}
!171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 64)
!172 = !DIDerivedType(tag: DW_TAG_typedef, name: "vonce_cb", file: !109, line: 34, baseType: !30)
!173 = !DILocalVariable(name: "o", arg: 1, scope: !168, file: !109, line: 53, type: !171)
!174 = !DILocation(line: 53, column: 21, scope: !168)
!175 = !DILocalVariable(name: "cb", arg: 2, scope: !168, file: !109, line: 53, type: !172)
!176 = !DILocation(line: 53, column: 33, scope: !168)
!177 = !DILocalVariable(name: "arg", arg: 3, scope: !168, file: !109, line: 53, type: !13)
!178 = !DILocation(line: 53, column: 43, scope: !168)
!179 = !DILocalVariable(name: "ret", scope: !168, file: !109, line: 55, type: !13)
!180 = !DILocation(line: 55, column: 11, scope: !168)
!181 = !DILocalVariable(name: "state", scope: !168, file: !109, line: 56, type: !33)
!182 = !DILocation(line: 56, column: 15, scope: !168)
!183 = !DILocation(line: 58, column: 28, scope: !184)
!184 = distinct !DILexicalBlock(scope: !168, file: !109, line: 58, column: 9)
!185 = !DILocation(line: 58, column: 9, scope: !184)
!186 = !DILocation(line: 58, column: 31, scope: !184)
!187 = !DILocation(line: 58, column: 9, scope: !168)
!188 = !DILocation(line: 59, column: 9, scope: !189)
!189 = distinct !DILexicalBlock(scope: !184, file: !109, line: 58, column: 46)
!190 = !DILocation(line: 62, column: 35, scope: !168)
!191 = !DILocation(line: 62, column: 13, scope: !168)
!192 = !DILocation(line: 62, column: 11, scope: !168)
!193 = !DILocation(line: 63, column: 9, scope: !194)
!194 = distinct !DILexicalBlock(scope: !168, file: !109, line: 63, column: 9)
!195 = !DILocation(line: 63, column: 15, scope: !194)
!196 = !DILocation(line: 63, column: 9, scope: !168)
!197 = !DILocation(line: 67, column: 15, scope: !198)
!198 = distinct !DILexicalBlock(scope: !194, file: !109, line: 63, column: 30)
!199 = !DILocation(line: 67, column: 18, scope: !198)
!200 = !DILocation(line: 67, column: 13, scope: !198)
!201 = !DILocation(line: 69, column: 29, scope: !198)
!202 = !DILocation(line: 69, column: 9, scope: !198)
!203 = !DILocation(line: 70, column: 21, scope: !198)
!204 = !DILocation(line: 70, column: 9, scope: !198)
!205 = !DILocation(line: 71, column: 16, scope: !198)
!206 = !DILocation(line: 71, column: 9, scope: !198)
!207 = !DILocation(line: 74, column: 5, scope: !168)
!208 = !DILocation(line: 74, column: 12, scope: !168)
!209 = !DILocation(line: 74, column: 18, scope: !168)
!210 = !DILocation(line: 75, column: 21, scope: !211)
!211 = distinct !DILexicalBlock(scope: !168, file: !109, line: 74, column: 33)
!212 = !DILocation(line: 75, column: 9, scope: !211)
!213 = !DILocation(line: 76, column: 36, scope: !211)
!214 = !DILocation(line: 76, column: 17, scope: !211)
!215 = !DILocation(line: 76, column: 15, scope: !211)
!216 = distinct !{!216, !207, !217, !218}
!217 = !DILocation(line: 77, column: 5, scope: !168)
!218 = !{!"llvm.loop.mustprogress"}
!219 = !DILocation(line: 78, column: 12, scope: !168)
!220 = !DILocation(line: 78, column: 5, scope: !168)
!221 = !DILocation(line: 79, column: 1, scope: !168)
!222 = distinct !DISubprogram(name: "main", scope: !45, file: !45, line: 46, type: !223, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!223 = !DISubroutineType(types: !224)
!224 = !{!15}
!225 = !DILocation(line: 48, column: 5, scope: !222)
!226 = !DILocation(line: 49, column: 5, scope: !222)
!227 = distinct !DISubprogram(name: "launch_threads", scope: !18, file: !18, line: 119, type: !228, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!228 = !DISubroutineType(types: !229)
!229 = !{null, !5, !29}
!230 = !DILocalVariable(name: "thread_count", arg: 1, scope: !227, file: !18, line: 119, type: !5)
!231 = !DILocation(line: 119, column: 24, scope: !227)
!232 = !DILocalVariable(name: "fun", arg: 2, scope: !227, file: !18, line: 119, type: !29)
!233 = !DILocation(line: 119, column: 51, scope: !227)
!234 = !DILocalVariable(name: "threads", scope: !227, file: !18, line: 121, type: !16)
!235 = !DILocation(line: 121, column: 17, scope: !227)
!236 = !DILocation(line: 121, column: 55, scope: !227)
!237 = !DILocation(line: 121, column: 53, scope: !227)
!238 = !DILocation(line: 121, column: 27, scope: !227)
!239 = !DILocation(line: 123, column: 20, scope: !227)
!240 = !DILocation(line: 123, column: 29, scope: !227)
!241 = !DILocation(line: 123, column: 43, scope: !227)
!242 = !DILocation(line: 123, column: 5, scope: !227)
!243 = !DILocation(line: 125, column: 19, scope: !227)
!244 = !DILocation(line: 125, column: 28, scope: !227)
!245 = !DILocation(line: 125, column: 5, scope: !227)
!246 = !DILocation(line: 127, column: 10, scope: !227)
!247 = !DILocation(line: 127, column: 5, scope: !227)
!248 = !DILocation(line: 128, column: 1, scope: !227)
!249 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !250, file: !250, line: 86, type: !251, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!250 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!251 = !DISubroutineType(types: !252)
!252 = !{!33, !253}
!253 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !254, size: 64)
!254 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !103)
!255 = !DILocalVariable(name: "a", arg: 1, scope: !249, file: !250, line: 86, type: !253)
!256 = !DILocation(line: 86, column: 39, scope: !249)
!257 = !DILocalVariable(name: "val", scope: !249, file: !250, line: 88, type: !33)
!258 = !DILocation(line: 88, column: 15, scope: !249)
!259 = !DILocation(line: 91, column: 32, scope: !249)
!260 = !DILocation(line: 91, column: 35, scope: !249)
!261 = !DILocation(line: 89, column: 5, scope: !249)
!262 = !{i64 646525}
!263 = !DILocation(line: 93, column: 12, scope: !249)
!264 = !DILocation(line: 93, column: 5, scope: !249)
!265 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !266, file: !266, line: 312, type: !267, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!266 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!267 = !DISubroutineType(types: !268)
!268 = !{!33, !269, !33, !33}
!269 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 64)
!270 = !DILocalVariable(name: "a", arg: 1, scope: !265, file: !266, line: 312, type: !269)
!271 = !DILocation(line: 312, column: 36, scope: !265)
!272 = !DILocalVariable(name: "e", arg: 2, scope: !265, file: !266, line: 312, type: !33)
!273 = !DILocation(line: 312, column: 49, scope: !265)
!274 = !DILocalVariable(name: "v", arg: 3, scope: !265, file: !266, line: 312, type: !33)
!275 = !DILocation(line: 312, column: 62, scope: !265)
!276 = !DILocalVariable(name: "oldv", scope: !265, file: !266, line: 314, type: !33)
!277 = !DILocation(line: 314, column: 15, scope: !265)
!278 = !DILocalVariable(name: "tmp", scope: !265, file: !266, line: 315, type: !33)
!279 = !DILocation(line: 315, column: 15, scope: !265)
!280 = !DILocation(line: 326, column: 22, scope: !265)
!281 = !DILocation(line: 326, column: 36, scope: !265)
!282 = !DILocation(line: 326, column: 48, scope: !265)
!283 = !DILocation(line: 326, column: 51, scope: !265)
!284 = !DILocation(line: 316, column: 5, scope: !265)
!285 = !{i64 711932, i64 711966, i64 711981, i64 712014, i64 712048, i64 712068, i64 712110, i64 712139}
!286 = !DILocation(line: 328, column: 12, scope: !265)
!287 = !DILocation(line: 328, column: 5, scope: !265)
!288 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !250, file: !250, line: 228, type: !289, scopeLine: 229, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!289 = !DISubroutineType(types: !290)
!290 = !{null, !269, !33}
!291 = !DILocalVariable(name: "a", arg: 1, scope: !288, file: !250, line: 228, type: !269)
!292 = !DILocation(line: 228, column: 34, scope: !288)
!293 = !DILocalVariable(name: "v", arg: 2, scope: !288, file: !250, line: 228, type: !33)
!294 = !DILocation(line: 228, column: 47, scope: !288)
!295 = !DILocation(line: 232, column: 32, scope: !288)
!296 = !DILocation(line: 232, column: 44, scope: !288)
!297 = !DILocation(line: 232, column: 47, scope: !288)
!298 = !DILocation(line: 230, column: 5, scope: !288)
!299 = !{i64 650941}
!300 = !DILocation(line: 234, column: 1, scope: !288)
!301 = distinct !DISubprogram(name: "vfutex_wake", scope: !85, file: !85, line: 69, type: !289, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!302 = !DILocalVariable(name: "m", arg: 1, scope: !301, file: !85, line: 69, type: !269)
!303 = !DILocation(line: 69, column: 26, scope: !301)
!304 = !DILocalVariable(name: "nthreads", arg: 2, scope: !301, file: !85, line: 69, type: !33)
!305 = !DILocation(line: 69, column: 39, scope: !301)
!306 = !DILocalVariable(name: "s", scope: !301, file: !85, line: 71, type: !307)
!307 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!308 = !DILocation(line: 71, column: 10, scope: !301)
!309 = !DILocation(line: 72, column: 34, scope: !301)
!310 = !DILocation(line: 72, column: 54, scope: !301)
!311 = !DILocation(line: 72, column: 14, scope: !301)
!312 = !DILocation(line: 72, column: 12, scope: !301)
!313 = !DILocation(line: 73, column: 9, scope: !314)
!314 = distinct !DILexicalBlock(scope: !301, file: !85, line: 73, column: 9)
!315 = !DILocation(line: 73, column: 11, scope: !314)
!316 = !DILocation(line: 73, column: 9, scope: !301)
!317 = !DILocation(line: 74, column: 9, scope: !318)
!318 = distinct !DILexicalBlock(scope: !314, file: !85, line: 73, column: 18)
!319 = !DILocation(line: 75, column: 9, scope: !318)
!320 = !DILocation(line: 77, column: 1, scope: !301)
!321 = distinct !DISubprogram(name: "vfutex_wait", scope: !85, file: !85, line: 54, type: !289, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!322 = !DILocalVariable(name: "m", arg: 1, scope: !321, file: !85, line: 54, type: !269)
!323 = !DILocation(line: 54, column: 26, scope: !321)
!324 = !DILocalVariable(name: "v", arg: 2, scope: !321, file: !85, line: 54, type: !33)
!325 = !DILocation(line: 54, column: 39, scope: !321)
!326 = !DILocalVariable(name: "s", scope: !321, file: !85, line: 56, type: !307)
!327 = !DILocation(line: 56, column: 10, scope: !321)
!328 = !DILocation(line: 57, column: 34, scope: !321)
!329 = !DILocation(line: 57, column: 54, scope: !321)
!330 = !DILocation(line: 57, column: 14, scope: !321)
!331 = !DILocation(line: 57, column: 12, scope: !321)
!332 = !DILocation(line: 58, column: 9, scope: !333)
!333 = distinct !DILexicalBlock(scope: !321, file: !85, line: 58, column: 9)
!334 = !DILocation(line: 58, column: 11, scope: !333)
!335 = !DILocation(line: 58, column: 17, scope: !333)
!336 = !DILocation(line: 58, column: 20, scope: !333)
!337 = !DILocation(line: 58, column: 26, scope: !333)
!338 = !DILocation(line: 58, column: 9, scope: !321)
!339 = !DILocation(line: 59, column: 9, scope: !340)
!340 = distinct !DILexicalBlock(scope: !333, file: !85, line: 58, column: 37)
!341 = !DILocation(line: 62, column: 9, scope: !342)
!342 = distinct !DILexicalBlock(scope: !321, file: !85, line: 62, column: 9)
!343 = !DILocation(line: 62, column: 11, scope: !342)
!344 = !DILocation(line: 62, column: 17, scope: !342)
!345 = !DILocation(line: 62, column: 20, scope: !342)
!346 = !DILocation(line: 62, column: 26, scope: !342)
!347 = !DILocation(line: 62, column: 9, scope: !321)
!348 = !DILocation(line: 63, column: 9, scope: !349)
!349 = distinct !DILexicalBlock(scope: !342, file: !85, line: 62, column: 37)
!350 = !DILocation(line: 64, column: 9, scope: !349)
!351 = !DILocation(line: 66, column: 1, scope: !321)
!352 = distinct !DISubprogram(name: "_vfutex_call", scope: !85, file: !85, line: 48, type: !353, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!353 = !DISubroutineType(types: !354)
!354 = !{!307, !14, !15, !15}
!355 = !DILocalVariable(name: "uaddr", arg: 1, scope: !352, file: !85, line: 48, type: !14)
!356 = !DILocation(line: 48, column: 19, scope: !352)
!357 = !DILocalVariable(name: "futex_op", arg: 2, scope: !352, file: !85, line: 48, type: !15)
!358 = !DILocation(line: 48, column: 30, scope: !352)
!359 = !DILocalVariable(name: "val", arg: 3, scope: !352, file: !85, line: 48, type: !15)
!360 = !DILocation(line: 48, column: 44, scope: !352)
!361 = !DILocation(line: 50, column: 31, scope: !352)
!362 = !DILocation(line: 50, column: 38, scope: !352)
!363 = !DILocation(line: 50, column: 48, scope: !352)
!364 = !DILocation(line: 50, column: 12, scope: !352)
!365 = !DILocation(line: 50, column: 5, scope: !352)
!366 = distinct !DISubprogram(name: "create_threads", scope: !18, file: !18, line: 91, type: !367, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!367 = !DISubroutineType(types: !368)
!368 = !{null, !16, !5, !29, !26}
!369 = !DILocalVariable(name: "threads", arg: 1, scope: !366, file: !18, line: 91, type: !16)
!370 = !DILocation(line: 91, column: 28, scope: !366)
!371 = !DILocalVariable(name: "num_threads", arg: 2, scope: !366, file: !18, line: 91, type: !5)
!372 = !DILocation(line: 91, column: 45, scope: !366)
!373 = !DILocalVariable(name: "fun", arg: 3, scope: !366, file: !18, line: 91, type: !29)
!374 = !DILocation(line: 91, column: 71, scope: !366)
!375 = !DILocalVariable(name: "bind", arg: 4, scope: !366, file: !18, line: 92, type: !26)
!376 = !DILocation(line: 92, column: 24, scope: !366)
!377 = !DILocalVariable(name: "i", scope: !366, file: !18, line: 94, type: !5)
!378 = !DILocation(line: 94, column: 13, scope: !366)
!379 = !DILocation(line: 95, column: 12, scope: !380)
!380 = distinct !DILexicalBlock(scope: !366, file: !18, line: 95, column: 5)
!381 = !DILocation(line: 95, column: 10, scope: !380)
!382 = !DILocation(line: 95, column: 17, scope: !383)
!383 = distinct !DILexicalBlock(scope: !380, file: !18, line: 95, column: 5)
!384 = !DILocation(line: 95, column: 21, scope: !383)
!385 = !DILocation(line: 95, column: 19, scope: !383)
!386 = !DILocation(line: 95, column: 5, scope: !380)
!387 = !DILocation(line: 96, column: 40, scope: !388)
!388 = distinct !DILexicalBlock(scope: !383, file: !18, line: 95, column: 39)
!389 = !DILocation(line: 96, column: 9, scope: !388)
!390 = !DILocation(line: 96, column: 17, scope: !388)
!391 = !DILocation(line: 96, column: 20, scope: !388)
!392 = !DILocation(line: 96, column: 38, scope: !388)
!393 = !DILocation(line: 97, column: 40, scope: !388)
!394 = !DILocation(line: 97, column: 9, scope: !388)
!395 = !DILocation(line: 97, column: 17, scope: !388)
!396 = !DILocation(line: 97, column: 20, scope: !388)
!397 = !DILocation(line: 97, column: 38, scope: !388)
!398 = !DILocation(line: 98, column: 40, scope: !388)
!399 = !DILocation(line: 98, column: 9, scope: !388)
!400 = !DILocation(line: 98, column: 17, scope: !388)
!401 = !DILocation(line: 98, column: 20, scope: !388)
!402 = !DILocation(line: 98, column: 38, scope: !388)
!403 = !DILocation(line: 99, column: 25, scope: !388)
!404 = !DILocation(line: 99, column: 33, scope: !388)
!405 = !DILocation(line: 99, column: 36, scope: !388)
!406 = !DILocation(line: 99, column: 55, scope: !388)
!407 = !DILocation(line: 99, column: 63, scope: !388)
!408 = !DILocation(line: 99, column: 9, scope: !388)
!409 = !DILocation(line: 100, column: 5, scope: !388)
!410 = !DILocation(line: 95, column: 35, scope: !383)
!411 = !DILocation(line: 95, column: 5, scope: !383)
!412 = distinct !{!412, !386, !413, !218}
!413 = !DILocation(line: 100, column: 5, scope: !380)
!414 = !DILocation(line: 101, column: 5, scope: !366)
!415 = !DILocation(line: 102, column: 1, scope: !366)
!416 = distinct !DISubprogram(name: "await_threads", scope: !18, file: !18, line: 105, type: !417, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!417 = !DISubroutineType(types: !418)
!418 = !{null, !16, !5}
!419 = !DILocalVariable(name: "threads", arg: 1, scope: !416, file: !18, line: 105, type: !16)
!420 = !DILocation(line: 105, column: 27, scope: !416)
!421 = !DILocalVariable(name: "num_threads", arg: 2, scope: !416, file: !18, line: 105, type: !5)
!422 = !DILocation(line: 105, column: 44, scope: !416)
!423 = !DILocalVariable(name: "i", scope: !416, file: !18, line: 107, type: !5)
!424 = !DILocation(line: 107, column: 13, scope: !416)
!425 = !DILocation(line: 108, column: 12, scope: !426)
!426 = distinct !DILexicalBlock(scope: !416, file: !18, line: 108, column: 5)
!427 = !DILocation(line: 108, column: 10, scope: !426)
!428 = !DILocation(line: 108, column: 17, scope: !429)
!429 = distinct !DILexicalBlock(scope: !426, file: !18, line: 108, column: 5)
!430 = !DILocation(line: 108, column: 21, scope: !429)
!431 = !DILocation(line: 108, column: 19, scope: !429)
!432 = !DILocation(line: 108, column: 5, scope: !426)
!433 = !DILocation(line: 109, column: 22, scope: !434)
!434 = distinct !DILexicalBlock(scope: !429, file: !18, line: 108, column: 39)
!435 = !DILocation(line: 109, column: 30, scope: !434)
!436 = !DILocation(line: 109, column: 33, scope: !434)
!437 = !DILocation(line: 109, column: 9, scope: !434)
!438 = !DILocation(line: 110, column: 5, scope: !434)
!439 = !DILocation(line: 108, column: 35, scope: !429)
!440 = !DILocation(line: 108, column: 5, scope: !429)
!441 = distinct !{!441, !432, !442, !218}
!442 = !DILocation(line: 110, column: 5, scope: !426)
!443 = !DILocation(line: 111, column: 1, scope: !416)
!444 = distinct !DISubprogram(name: "common_run", scope: !18, file: !18, line: 51, type: !31, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!445 = !DILocalVariable(name: "args", arg: 1, scope: !444, file: !18, line: 51, type: !13)
!446 = !DILocation(line: 51, column: 18, scope: !444)
!447 = !DILocalVariable(name: "run_info", scope: !444, file: !18, line: 53, type: !16)
!448 = !DILocation(line: 53, column: 17, scope: !444)
!449 = !DILocation(line: 53, column: 42, scope: !444)
!450 = !DILocation(line: 55, column: 9, scope: !451)
!451 = distinct !DILexicalBlock(scope: !444, file: !18, line: 55, column: 9)
!452 = !DILocation(line: 55, column: 19, scope: !451)
!453 = !DILocation(line: 55, column: 9, scope: !444)
!454 = !DILocation(line: 56, column: 26, scope: !451)
!455 = !DILocation(line: 56, column: 36, scope: !451)
!456 = !DILocation(line: 56, column: 9, scope: !451)
!457 = !DILocation(line: 58, column: 5, scope: !444)
!458 = distinct !{!458, !457, !459, !218}
!459 = !DILocation(line: 58, column: 25, scope: !444)
!460 = !DILocation(line: 60, column: 12, scope: !444)
!461 = !DILocation(line: 60, column: 22, scope: !444)
!462 = !DILocation(line: 60, column: 38, scope: !444)
!463 = !DILocation(line: 60, column: 48, scope: !444)
!464 = !DILocation(line: 60, column: 30, scope: !444)
!465 = !DILocation(line: 60, column: 5, scope: !444)
!466 = distinct !DISubprogram(name: "vatomic32_write", scope: !250, file: !250, line: 214, type: !289, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!467 = !DILocalVariable(name: "a", arg: 1, scope: !466, file: !250, line: 214, type: !269)
!468 = !DILocation(line: 214, column: 30, scope: !466)
!469 = !DILocalVariable(name: "v", arg: 2, scope: !466, file: !250, line: 214, type: !33)
!470 = !DILocation(line: 214, column: 43, scope: !466)
!471 = !DILocation(line: 218, column: 32, scope: !466)
!472 = !DILocation(line: 218, column: 44, scope: !466)
!473 = !DILocation(line: 218, column: 47, scope: !466)
!474 = !DILocation(line: 216, column: 5, scope: !466)
!475 = !{i64 650471}
!476 = !DILocation(line: 220, column: 1, scope: !466)
!477 = distinct !DISubprogram(name: "set_cpu_affinity", scope: !18, file: !18, line: 69, type: !478, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!478 = !DISubroutineType(types: !479)
!479 = !{null, !5}
!480 = !DILocalVariable(name: "target_cpu", arg: 1, scope: !477, file: !18, line: 69, type: !5)
!481 = !DILocation(line: 69, column: 26, scope: !477)
!482 = !DILocalVariable(name: "number_of_cores", scope: !477, file: !18, line: 72, type: !15)
!483 = !DILocation(line: 72, column: 9, scope: !477)
!484 = !DILocation(line: 72, column: 27, scope: !477)
!485 = !DILocalVariable(name: "set", scope: !477, file: !18, line: 74, type: !486)
!486 = !DIDerivedType(tag: DW_TAG_typedef, name: "cpu_set_t", file: !40, line: 42, baseType: !487)
!487 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !40, line: 39, size: 1024, elements: !488)
!488 = !{!489}
!489 = !DIDerivedType(tag: DW_TAG_member, name: "__bits", scope: !487, file: !40, line: 41, baseType: !490, size: 1024)
!490 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 1024, elements: !79)
!491 = !DILocation(line: 74, column: 15, scope: !477)
!492 = !DILocation(line: 75, column: 5, scope: !477)
!493 = !DILocalVariable(name: "core", scope: !477, file: !18, line: 78, type: !5)
!494 = !DILocation(line: 78, column: 13, scope: !477)
!495 = !DILocation(line: 78, column: 20, scope: !477)
!496 = !DILocation(line: 78, column: 44, scope: !477)
!497 = !DILocation(line: 78, column: 33, scope: !477)
!498 = !DILocation(line: 78, column: 31, scope: !477)
!499 = !DILocalVariable(name: "__cpu", scope: !500, file: !18, line: 80, type: !7)
!500 = distinct !DILexicalBlock(scope: !477, file: !18, line: 80, column: 5)
!501 = !DILocation(line: 80, column: 5, scope: !500)
!502 = !DILocation(line: 82, column: 9, scope: !503)
!503 = distinct !DILexicalBlock(scope: !477, file: !18, line: 82, column: 9)
!504 = !DILocation(line: 82, column: 49, scope: !503)
!505 = !DILocation(line: 82, column: 9, scope: !477)
!506 = !DILocation(line: 83, column: 9, scope: !507)
!507 = distinct !DILexicalBlock(scope: !508, file: !18, line: 83, column: 9)
!508 = distinct !DILexicalBlock(scope: !509, file: !18, line: 83, column: 9)
!509 = distinct !DILexicalBlock(scope: !503, file: !18, line: 82, column: 54)
!510 = !DILocation(line: 88, column: 1, scope: !477)
!511 = distinct !DISubprogram(name: "vatomic32_read", scope: !250, file: !250, line: 70, type: !251, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!512 = !DILocalVariable(name: "a", arg: 1, scope: !511, file: !250, line: 70, type: !253)
!513 = !DILocation(line: 70, column: 35, scope: !511)
!514 = !DILocalVariable(name: "val", scope: !511, file: !250, line: 72, type: !33)
!515 = !DILocation(line: 72, column: 15, scope: !511)
!516 = !DILocation(line: 75, column: 32, scope: !511)
!517 = !DILocation(line: 75, column: 35, scope: !511)
!518 = !DILocation(line: 73, column: 5, scope: !511)
!519 = !{i64 646023}
!520 = !DILocation(line: 77, column: 12, scope: !511)
!521 = !DILocation(line: 77, column: 5, scope: !511)
