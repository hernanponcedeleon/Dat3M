; ModuleID = '/opt/libvsync/test/spinlock/seqcount.c'
source_filename = "/opt/libvsync/test/spinlock/seqcount.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.vatomic32_s = type { i32 }

@g_seq_cnt = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !0
@g_cs_x = dso_local global i32 0, align 4, !dbg !40
@g_cs_y = dso_local global i32 0, align 4, !dbg !42
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [39 x i8] c"/opt/libvsync/test/spinlock/seqcount.c\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [14 x i8] c"(s >> 1) == a\00", align 1, !dbg !35

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !59 {
  ret void, !dbg !63
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !64 {
  ret void, !dbg !65
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !66 {
  ret void, !dbg !67
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !68 {
  ret void, !dbg !69
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !70 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !74, !DIExpression(), !75)
  br label %3, !dbg !76

3:                                                ; preds = %1
  br label %4, !dbg !77

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !79
  br label %6, !dbg !79

6:                                                ; preds = %4
  br label %7, !dbg !81

7:                                                ; preds = %6
  br label %8, !dbg !79

8:                                                ; preds = %7
  br label %9, !dbg !77

9:                                                ; preds = %8
  ret void, !dbg !83
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !84 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !85, !DIExpression(), !86)
  br label %3, !dbg !87

3:                                                ; preds = %1
  br label %4, !dbg !88

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !90
  br label %6, !dbg !90

6:                                                ; preds = %4
  br label %7, !dbg !92

7:                                                ; preds = %6
  br label %8, !dbg !90

8:                                                ; preds = %7
  br label %9, !dbg !88

9:                                                ; preds = %8
  ret void, !dbg !94
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !95 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !96, !DIExpression(), !97)
  br label %3, !dbg !98

3:                                                ; preds = %1
  br label %4, !dbg !99

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !101
  br label %6, !dbg !101

6:                                                ; preds = %4
  br label %7, !dbg !103

7:                                                ; preds = %6
  br label %8, !dbg !101

8:                                                ; preds = %7
  br label %9, !dbg !99

9:                                                ; preds = %8
  ret void, !dbg !105
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !106 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !107, !DIExpression(), !108)
  br label %3, !dbg !109

3:                                                ; preds = %1
  br label %4, !dbg !110

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !112
  br label %6, !dbg !112

6:                                                ; preds = %4
  br label %7, !dbg !114

7:                                                ; preds = %6
  br label %8, !dbg !112

8:                                                ; preds = %7
  br label %9, !dbg !110

9:                                                ; preds = %8
  ret void, !dbg !116
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !117 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !121, !DIExpression(), !128)
  call void @init(), !dbg !129
    #dbg_declare(ptr %3, !130, !DIExpression(), !132)
  store i32 0, ptr %3, align 4, !dbg !132
  br label %6, !dbg !133

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4, !dbg !134
  %8 = icmp ult i32 %7, 1, !dbg !136
  br i1 %8, label %9, label %18, !dbg !137

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !138
  %11 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %10, !dbg !140
  %12 = load i32, ptr %3, align 4, !dbg !141
  %13 = inttoptr i32 %12 to ptr, !dbg !142
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !143
  br label %15, !dbg !144

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4, !dbg !145
  %17 = add i32 %16, 1, !dbg !145
  store i32 %17, ptr %3, align 4, !dbg !145
  br label %6, !dbg !146, !llvm.loop !147

18:                                               ; preds = %6
    #dbg_declare(ptr %4, !150, !DIExpression(), !152)
  store i32 1, ptr %4, align 4, !dbg !152
  br label %19, !dbg !153

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4, !dbg !154
  %21 = icmp ult i32 %20, 3, !dbg !156
  br i1 %21, label %22, label %31, !dbg !157

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4, !dbg !158
  %24 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %23, !dbg !160
  %25 = load i32, ptr %4, align 4, !dbg !161
  %26 = inttoptr i32 %25 to ptr, !dbg !162
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !163
  br label %28, !dbg !164

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4, !dbg !165
  %30 = add i32 %29, 1, !dbg !165
  store i32 %30, ptr %4, align 4, !dbg !165
  br label %19, !dbg !166, !llvm.loop !167

31:                                               ; preds = %19
  call void @post(), !dbg !169
    #dbg_declare(ptr %5, !170, !DIExpression(), !172)
  store i32 0, ptr %5, align 4, !dbg !172
  br label %32, !dbg !173

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4, !dbg !174
  %34 = icmp ult i32 %33, 3, !dbg !176
  br i1 %34, label %35, label %43, !dbg !177

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4, !dbg !178
  %37 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %36, !dbg !180
  %38 = load i32, ptr %37, align 4, !dbg !180
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null), !dbg !181
  br label %40, !dbg !182

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4, !dbg !183
  %42 = add i32 %41, 1, !dbg !183
  store i32 %42, ptr %5, align 4, !dbg !183
  br label %32, !dbg !184, !llvm.loop !185

43:                                               ; preds = %32
  call void @check(), !dbg !187
  call void @fini(), !dbg !188
  ret i32 0, !dbg !189
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 !dbg !190 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !193, !DIExpression(), !194)
    #dbg_declare(ptr %3, !195, !DIExpression(), !196)
  %4 = load ptr, ptr %2, align 4, !dbg !197
  %5 = ptrtoint ptr %4 to i32, !dbg !198
  store i32 %5, ptr %3, align 4, !dbg !196
  %6 = load i32, ptr %3, align 4, !dbg !199
  call void @writer_acquire(i32 noundef %6), !dbg !200
  %7 = load i32, ptr %3, align 4, !dbg !201
  call void @writer_cs(i32 noundef %7), !dbg !202
  %8 = load i32, ptr %3, align 4, !dbg !203
  call void @writer_release(i32 noundef %8), !dbg !204
  ret ptr null, !dbg !205
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 !dbg !206 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !207, !DIExpression(), !208)
    #dbg_declare(ptr %3, !209, !DIExpression(), !210)
  %4 = load ptr, ptr %2, align 4, !dbg !211
  %5 = ptrtoint ptr %4 to i32, !dbg !212
  store i32 %5, ptr %3, align 4, !dbg !210
  %6 = load i32, ptr %3, align 4, !dbg !213
  call void @reader_acquire(i32 noundef %6), !dbg !214
  %7 = load i32, ptr %3, align 4, !dbg !215
  call void @reader_cs(i32 noundef %7), !dbg !216
  %8 = load i32, ptr %3, align 4, !dbg !217
  call void @reader_release(i32 noundef %8), !dbg !218
  ret ptr null, !dbg !219
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !220 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !221, !DIExpression(), !222)
  br label %4, !dbg !223

4:                                                ; preds = %1
  br label %5, !dbg !224

5:                                                ; preds = %4
  %6 = load i32, ptr %2, align 4, !dbg !226
  br label %7, !dbg !226

7:                                                ; preds = %5
  br label %8, !dbg !228

8:                                                ; preds = %7
  br label %9, !dbg !226

9:                                                ; preds = %8
  br label %10, !dbg !224

10:                                               ; preds = %9
    #dbg_declare(ptr %3, !230, !DIExpression(), !232)
  %11 = call i32 @seqcount_wbegin(ptr noundef @g_seq_cnt), !dbg !233
  store i32 %11, ptr %3, align 4, !dbg !232
  %12 = load i32, ptr @g_cs_x, align 4, !dbg !234
  %13 = add i32 %12, 1, !dbg !234
  store i32 %13, ptr @g_cs_x, align 4, !dbg !234
  %14 = load i32, ptr @g_cs_y, align 4, !dbg !235
  %15 = add i32 %14, 1, !dbg !235
  store i32 %15, ptr @g_cs_y, align 4, !dbg !235
  %16 = load i32, ptr %3, align 4, !dbg !236
  call void @seqcount_wend(ptr noundef @g_seq_cnt, i32 noundef %16), !dbg !237
  ret void, !dbg !238
}

; Function Attrs: noinline nounwind optnone
define internal i32 @seqcount_wbegin(ptr noundef %0) #0 !dbg !239 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !243, !DIExpression(), !244)
    #dbg_declare(ptr %3, !245, !DIExpression(), !246)
  %4 = load ptr, ptr %2, align 4, !dbg !247
  %5 = call i32 @vatomic32_read_rlx(ptr noundef %4), !dbg !248
  store i32 %5, ptr %3, align 4, !dbg !246
  %6 = load ptr, ptr %2, align 4, !dbg !249
  %7 = load i32, ptr %3, align 4, !dbg !250
  %8 = add i32 %7, 1, !dbg !251
  call void @vatomic32_write_rlx(ptr noundef %6, i32 noundef %8), !dbg !252
  call void @vatomic_fence_rel(), !dbg !253
  %9 = load i32, ptr %3, align 4, !dbg !254
  ret i32 %9, !dbg !255
}

; Function Attrs: noinline nounwind optnone
define internal void @seqcount_wend(ptr noundef %0, i32 noundef %1) #0 !dbg !256 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !259, !DIExpression(), !260)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !261, !DIExpression(), !262)
  %5 = load ptr, ptr %3, align 4, !dbg !263
  %6 = load i32, ptr %4, align 4, !dbg !264
  %7 = add i32 %6, 2, !dbg !265
  call void @vatomic32_write_rel(ptr noundef %5, i32 noundef %7), !dbg !266
  ret void, !dbg !267
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !268 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !269, !DIExpression(), !270)
    #dbg_declare(ptr %3, !271, !DIExpression(), !272)
  store i32 0, ptr %3, align 4, !dbg !272
    #dbg_declare(ptr %4, !273, !DIExpression(), !274)
  store i32 0, ptr %4, align 4, !dbg !274
    #dbg_declare(ptr %5, !275, !DIExpression(), !276)
  store i32 0, ptr %5, align 4, !dbg !276
  br label %6, !dbg !277

6:                                                ; preds = %10, %1
  %7 = call i32 @seqcount_rbegin(ptr noundef @g_seq_cnt), !dbg !278
  store i32 %7, ptr %5, align 4, !dbg !280
  %8 = load i32, ptr @g_cs_x, align 4, !dbg !281
  store i32 %8, ptr %3, align 4, !dbg !282
  %9 = load i32, ptr @g_cs_y, align 4, !dbg !283
  store i32 %9, ptr %4, align 4, !dbg !284
  br label %10, !dbg !285

10:                                               ; preds = %6
  %11 = load i32, ptr %5, align 4, !dbg !286
  %12 = call zeroext i1 @seqcount_rend(ptr noundef @g_seq_cnt, i32 noundef %11), !dbg !286
  %13 = xor i1 %12, true, !dbg !286
  br i1 %13, label %6, label %14, !dbg !285, !llvm.loop !287

14:                                               ; preds = %10
  %15 = load i32, ptr %3, align 4, !dbg !288
  %16 = load i32, ptr %4, align 4, !dbg !288
  %17 = icmp eq i32 %15, %16, !dbg !288
  br i1 %17, label %18, label %19, !dbg !291

18:                                               ; preds = %14
  br label %20, !dbg !291

19:                                               ; preds = %14
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 40, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !288
  unreachable, !dbg !288

20:                                               ; preds = %18
  %21 = load i32, ptr %5, align 4, !dbg !292
  %22 = lshr i32 %21, 1, !dbg !292
  %23 = load i32, ptr %3, align 4, !dbg !292
  %24 = icmp eq i32 %22, %23, !dbg !292
  br i1 %24, label %25, label %26, !dbg !295

25:                                               ; preds = %20
  br label %27, !dbg !295

26:                                               ; preds = %20
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 41, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !292
  unreachable, !dbg !292

27:                                               ; preds = %25
  br label %28, !dbg !296

28:                                               ; preds = %27
  br label %29, !dbg !297

29:                                               ; preds = %28
  %30 = load i32, ptr %3, align 4, !dbg !299
  br label %31, !dbg !299

31:                                               ; preds = %29
  %32 = load i32, ptr %4, align 4, !dbg !301
  br label %33, !dbg !301

33:                                               ; preds = %31
  %34 = load i32, ptr %2, align 4, !dbg !303
  br label %35, !dbg !303

35:                                               ; preds = %33
  br label %36, !dbg !305

36:                                               ; preds = %35
  br label %37, !dbg !303

37:                                               ; preds = %36
  br label %38, !dbg !301

38:                                               ; preds = %37
  br label %39, !dbg !299

39:                                               ; preds = %38
  br label %40, !dbg !297

40:                                               ; preds = %39
  ret void, !dbg !307
}

; Function Attrs: noinline nounwind optnone
define internal i32 @seqcount_rbegin(ptr noundef %0) #0 !dbg !308 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !309, !DIExpression(), !310)
    #dbg_declare(ptr %3, !311, !DIExpression(), !312)
  %4 = load ptr, ptr %2, align 4, !dbg !313
  %5 = call i32 @vatomic32_read_acq(ptr noundef %4), !dbg !314
  %6 = and i32 %5, -2, !dbg !315
  store i32 %6, ptr %3, align 4, !dbg !312
  %7 = load i32, ptr %3, align 4, !dbg !316
  ret i32 %7, !dbg !317
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @seqcount_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !318 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !323, !DIExpression(), !324)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !325, !DIExpression(), !326)
  call void @vatomic_fence_acq(), !dbg !327
  %5 = load ptr, ptr %3, align 4, !dbg !328
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !329
  %7 = load i32, ptr %4, align 4, !dbg !330
  %8 = icmp eq i32 %6, %7, !dbg !331
  ret i1 %8, !dbg !332
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !333 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !339, !DIExpression(), !340)
    #dbg_declare(ptr %3, !341, !DIExpression(), !342)
  %4 = load ptr, ptr %2, align 4, !dbg !343
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !344
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !dbg !345, !srcloc !346
  store i32 %6, ptr %3, align 4, !dbg !345
  %7 = load i32, ptr %3, align 4, !dbg !347
  ret i32 %7, !dbg !348
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !349 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !353, !DIExpression(), !354)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !355, !DIExpression(), !356)
  %5 = load i32, ptr %4, align 4, !dbg !357
  %6 = load ptr, ptr %3, align 4, !dbg !358
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !359
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !dbg !360, !srcloc !361
  ret void, !dbg !362
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_rel() #0 !dbg !363 {
  call void asm sideeffect "dmb ish", "~{memory}"() #4, !dbg !364, !srcloc !365
  ret void, !dbg !366
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !367 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !368, !DIExpression(), !369)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !370, !DIExpression(), !371)
  %5 = load i32, ptr %4, align 4, !dbg !372
  %6 = load ptr, ptr %3, align 4, !dbg !373
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !374
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !dbg !375, !srcloc !376
  ret void, !dbg !377
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !378 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !379, !DIExpression(), !380)
    #dbg_declare(ptr %3, !381, !DIExpression(), !382)
  %4 = load ptr, ptr %2, align 4, !dbg !383
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !384
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !dbg !385, !srcloc !386
  store i32 %6, ptr %3, align 4, !dbg !385
  %7 = load i32, ptr %3, align 4, !dbg !387
  ret i32 %7, !dbg !388
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_acq() #0 !dbg !389 {
  call void asm sideeffect "dmb ish", "~{memory}"() #4, !dbg !390, !srcloc !391
  ret void, !dbg !392
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!51, !52, !53, !54, !55, !56, !57}
!llvm.ident = !{!58}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_seq_cnt", scope: !2, file: !19, line: 13, type: !44, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/seqcount.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "4695b5f150ea5bdda565b37220ea83a6")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 85, baseType: !12)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !{!17, !24, !29, !35, !0, !40, !42}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 40, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/test/spinlock/seqcount.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "4695b5f150ea5bdda565b37220ea83a6")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 56, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 7)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 40, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 312, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 39)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 40, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 208, elements: !33)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !{!34}
!34 = !DISubrange(count: 26)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !19, line: 41, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 112, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 14)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 14, type: !6, isLocal: false, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 14, type: !6, isLocal: false, isDefinition: true)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqcount_t", file: !45, line: 28, baseType: !46)
!45 = !DIFile(filename: "libvsync/include/vsync/spinlock/seqcount.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "027a2fa2e7c02d9f480808800393fa53")
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !47, line: 35, baseType: !48)
!47 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !47, line: 33, size: 32, align: 32, elements: !49)
!49 = !{!50}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !48, file: !47, line: 34, baseType: !6, size: 32)
!51 = !{i32 7, !"Dwarf Version", i32 5}
!52 = !{i32 2, !"Debug Info Version", i32 3}
!53 = !{i32 1, !"wchar_size", i32 4}
!54 = !{i32 1, !"min_enum_size", i32 4}
!55 = !{i32 8, !"PIC Level", i32 2}
!56 = !{i32 7, !"PIE Level", i32 2}
!57 = !{i32 7, !"frame-pointer", i32 2}
!58 = !{!"Debian clang version 19.1.7 (3+b1)"}
!59 = distinct !DISubprogram(name: "init", scope: !60, file: !60, line: 59, type: !61, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!60 = !DIFile(filename: "libvsync/test/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "90c8963b4d7f6f3d010798e5c37e672f")
!61 = !DISubroutineType(types: !62)
!62 = !{null}
!63 = !DILocation(line: 61, column: 1, scope: !59)
!64 = distinct !DISubprogram(name: "post", scope: !60, file: !60, line: 68, type: !61, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!65 = !DILocation(line: 70, column: 1, scope: !64)
!66 = distinct !DISubprogram(name: "fini", scope: !60, file: !60, line: 77, type: !61, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!67 = !DILocation(line: 79, column: 1, scope: !66)
!68 = distinct !DISubprogram(name: "check", scope: !60, file: !60, line: 86, type: !61, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!69 = !DILocation(line: 88, column: 1, scope: !68)
!70 = distinct !DISubprogram(name: "writer_acquire", scope: !60, file: !60, line: 90, type: !71, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!71 = !DISubroutineType(types: !72)
!72 = !{null, !6}
!73 = !{}
!74 = !DILocalVariable(name: "tid", arg: 1, scope: !70, file: !60, line: 90, type: !6)
!75 = !DILocation(line: 90, column: 26, scope: !70)
!76 = !DILocation(line: 92, column: 5, scope: !70)
!77 = !DILocation(line: 92, column: 5, scope: !78)
!78 = distinct !DILexicalBlock(scope: !70, file: !60, line: 92, column: 5)
!79 = !DILocation(line: 92, column: 5, scope: !80)
!80 = distinct !DILexicalBlock(scope: !78, file: !60, line: 92, column: 5)
!81 = !DILocation(line: 92, column: 5, scope: !82)
!82 = distinct !DILexicalBlock(scope: !80, file: !60, line: 92, column: 5)
!83 = !DILocation(line: 93, column: 1, scope: !70)
!84 = distinct !DISubprogram(name: "writer_release", scope: !60, file: !60, line: 95, type: !71, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!85 = !DILocalVariable(name: "tid", arg: 1, scope: !84, file: !60, line: 95, type: !6)
!86 = !DILocation(line: 95, column: 26, scope: !84)
!87 = !DILocation(line: 97, column: 5, scope: !84)
!88 = !DILocation(line: 97, column: 5, scope: !89)
!89 = distinct !DILexicalBlock(scope: !84, file: !60, line: 97, column: 5)
!90 = !DILocation(line: 97, column: 5, scope: !91)
!91 = distinct !DILexicalBlock(scope: !89, file: !60, line: 97, column: 5)
!92 = !DILocation(line: 97, column: 5, scope: !93)
!93 = distinct !DILexicalBlock(scope: !91, file: !60, line: 97, column: 5)
!94 = !DILocation(line: 98, column: 1, scope: !84)
!95 = distinct !DISubprogram(name: "reader_acquire", scope: !60, file: !60, line: 100, type: !71, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!96 = !DILocalVariable(name: "tid", arg: 1, scope: !95, file: !60, line: 100, type: !6)
!97 = !DILocation(line: 100, column: 26, scope: !95)
!98 = !DILocation(line: 102, column: 5, scope: !95)
!99 = !DILocation(line: 102, column: 5, scope: !100)
!100 = distinct !DILexicalBlock(scope: !95, file: !60, line: 102, column: 5)
!101 = !DILocation(line: 102, column: 5, scope: !102)
!102 = distinct !DILexicalBlock(scope: !100, file: !60, line: 102, column: 5)
!103 = !DILocation(line: 102, column: 5, scope: !104)
!104 = distinct !DILexicalBlock(scope: !102, file: !60, line: 102, column: 5)
!105 = !DILocation(line: 103, column: 1, scope: !95)
!106 = distinct !DISubprogram(name: "reader_release", scope: !60, file: !60, line: 105, type: !71, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!107 = !DILocalVariable(name: "tid", arg: 1, scope: !106, file: !60, line: 105, type: !6)
!108 = !DILocation(line: 105, column: 26, scope: !106)
!109 = !DILocation(line: 107, column: 5, scope: !106)
!110 = !DILocation(line: 107, column: 5, scope: !111)
!111 = distinct !DILexicalBlock(scope: !106, file: !60, line: 107, column: 5)
!112 = !DILocation(line: 107, column: 5, scope: !113)
!113 = distinct !DILexicalBlock(scope: !111, file: !60, line: 107, column: 5)
!114 = !DILocation(line: 107, column: 5, scope: !115)
!115 = distinct !DILexicalBlock(scope: !113, file: !60, line: 107, column: 5)
!116 = !DILocation(line: 108, column: 1, scope: !106)
!117 = distinct !DISubprogram(name: "main", scope: !60, file: !60, line: 162, type: !118, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!118 = !DISubroutineType(types: !119)
!119 = !{!120}
!120 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!121 = !DILocalVariable(name: "t", scope: !117, file: !60, line: 164, type: !122)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 96, elements: !126)
!123 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !124, line: 27, baseType: !125)
!124 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!125 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!126 = !{!127}
!127 = !DISubrange(count: 3)
!128 = !DILocation(line: 164, column: 15, scope: !117)
!129 = !DILocation(line: 171, column: 5, scope: !117)
!130 = !DILocalVariable(name: "i", scope: !131, file: !60, line: 173, type: !13)
!131 = distinct !DILexicalBlock(scope: !117, file: !60, line: 173, column: 5)
!132 = !DILocation(line: 173, column: 21, scope: !131)
!133 = !DILocation(line: 173, column: 10, scope: !131)
!134 = !DILocation(line: 173, column: 28, scope: !135)
!135 = distinct !DILexicalBlock(scope: !131, file: !60, line: 173, column: 5)
!136 = !DILocation(line: 173, column: 30, scope: !135)
!137 = !DILocation(line: 173, column: 5, scope: !131)
!138 = !DILocation(line: 174, column: 33, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !60, line: 173, column: 47)
!140 = !DILocation(line: 174, column: 31, scope: !139)
!141 = !DILocation(line: 174, column: 56, scope: !139)
!142 = !DILocation(line: 174, column: 48, scope: !139)
!143 = !DILocation(line: 174, column: 15, scope: !139)
!144 = !DILocation(line: 175, column: 5, scope: !139)
!145 = !DILocation(line: 173, column: 43, scope: !135)
!146 = !DILocation(line: 173, column: 5, scope: !135)
!147 = distinct !{!147, !137, !148, !149}
!148 = !DILocation(line: 175, column: 5, scope: !131)
!149 = !{!"llvm.loop.mustprogress"}
!150 = !DILocalVariable(name: "i", scope: !151, file: !60, line: 177, type: !13)
!151 = distinct !DILexicalBlock(scope: !117, file: !60, line: 177, column: 5)
!152 = !DILocation(line: 177, column: 21, scope: !151)
!153 = !DILocation(line: 177, column: 10, scope: !151)
!154 = !DILocation(line: 177, column: 35, scope: !155)
!155 = distinct !DILexicalBlock(scope: !151, file: !60, line: 177, column: 5)
!156 = !DILocation(line: 177, column: 37, scope: !155)
!157 = !DILocation(line: 177, column: 5, scope: !151)
!158 = !DILocation(line: 178, column: 33, scope: !159)
!159 = distinct !DILexicalBlock(scope: !155, file: !60, line: 177, column: 54)
!160 = !DILocation(line: 178, column: 31, scope: !159)
!161 = !DILocation(line: 178, column: 56, scope: !159)
!162 = !DILocation(line: 178, column: 48, scope: !159)
!163 = !DILocation(line: 178, column: 15, scope: !159)
!164 = !DILocation(line: 179, column: 5, scope: !159)
!165 = !DILocation(line: 177, column: 50, scope: !155)
!166 = !DILocation(line: 177, column: 5, scope: !155)
!167 = distinct !{!167, !157, !168, !149}
!168 = !DILocation(line: 179, column: 5, scope: !151)
!169 = !DILocation(line: 181, column: 5, scope: !117)
!170 = !DILocalVariable(name: "i", scope: !171, file: !60, line: 183, type: !13)
!171 = distinct !DILexicalBlock(scope: !117, file: !60, line: 183, column: 5)
!172 = !DILocation(line: 183, column: 21, scope: !171)
!173 = !DILocation(line: 183, column: 10, scope: !171)
!174 = !DILocation(line: 183, column: 28, scope: !175)
!175 = distinct !DILexicalBlock(scope: !171, file: !60, line: 183, column: 5)
!176 = !DILocation(line: 183, column: 30, scope: !175)
!177 = !DILocation(line: 183, column: 5, scope: !171)
!178 = !DILocation(line: 184, column: 30, scope: !179)
!179 = distinct !DILexicalBlock(scope: !175, file: !60, line: 183, column: 47)
!180 = !DILocation(line: 184, column: 28, scope: !179)
!181 = !DILocation(line: 184, column: 15, scope: !179)
!182 = !DILocation(line: 185, column: 5, scope: !179)
!183 = !DILocation(line: 183, column: 43, scope: !175)
!184 = !DILocation(line: 183, column: 5, scope: !175)
!185 = distinct !{!185, !177, !186, !149}
!186 = !DILocation(line: 185, column: 5, scope: !171)
!187 = !DILocation(line: 192, column: 5, scope: !117)
!188 = !DILocation(line: 193, column: 5, scope: !117)
!189 = !DILocation(line: 195, column: 5, scope: !117)
!190 = distinct !DISubprogram(name: "writer", scope: !60, file: !60, line: 141, type: !191, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!191 = !DISubroutineType(types: !192)
!192 = !{!5, !5}
!193 = !DILocalVariable(name: "arg", arg: 1, scope: !190, file: !60, line: 141, type: !5)
!194 = !DILocation(line: 141, column: 14, scope: !190)
!195 = !DILocalVariable(name: "tid", scope: !190, file: !60, line: 143, type: !6)
!196 = !DILocation(line: 143, column: 15, scope: !190)
!197 = !DILocation(line: 143, column: 44, scope: !190)
!198 = !DILocation(line: 143, column: 32, scope: !190)
!199 = !DILocation(line: 144, column: 20, scope: !190)
!200 = !DILocation(line: 144, column: 5, scope: !190)
!201 = !DILocation(line: 145, column: 15, scope: !190)
!202 = !DILocation(line: 145, column: 5, scope: !190)
!203 = !DILocation(line: 146, column: 20, scope: !190)
!204 = !DILocation(line: 146, column: 5, scope: !190)
!205 = !DILocation(line: 147, column: 5, scope: !190)
!206 = distinct !DISubprogram(name: "reader", scope: !60, file: !60, line: 151, type: !191, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!207 = !DILocalVariable(name: "arg", arg: 1, scope: !206, file: !60, line: 151, type: !5)
!208 = !DILocation(line: 151, column: 14, scope: !206)
!209 = !DILocalVariable(name: "tid", scope: !206, file: !60, line: 153, type: !6)
!210 = !DILocation(line: 153, column: 15, scope: !206)
!211 = !DILocation(line: 153, column: 44, scope: !206)
!212 = !DILocation(line: 153, column: 32, scope: !206)
!213 = !DILocation(line: 154, column: 20, scope: !206)
!214 = !DILocation(line: 154, column: 5, scope: !206)
!215 = !DILocation(line: 155, column: 15, scope: !206)
!216 = !DILocation(line: 155, column: 5, scope: !206)
!217 = !DILocation(line: 156, column: 20, scope: !206)
!218 = !DILocation(line: 156, column: 5, scope: !206)
!219 = !DILocation(line: 158, column: 5, scope: !206)
!220 = distinct !DISubprogram(name: "writer_cs", scope: !19, file: !19, line: 17, type: !71, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!221 = !DILocalVariable(name: "tid", arg: 1, scope: !220, file: !19, line: 17, type: !6)
!222 = !DILocation(line: 17, column: 21, scope: !220)
!223 = !DILocation(line: 19, column: 5, scope: !220)
!224 = !DILocation(line: 19, column: 5, scope: !225)
!225 = distinct !DILexicalBlock(scope: !220, file: !19, line: 19, column: 5)
!226 = !DILocation(line: 19, column: 5, scope: !227)
!227 = distinct !DILexicalBlock(scope: !225, file: !19, line: 19, column: 5)
!228 = !DILocation(line: 19, column: 5, scope: !229)
!229 = distinct !DILexicalBlock(scope: !227, file: !19, line: 19, column: 5)
!230 = !DILocalVariable(name: "s", scope: !220, file: !19, line: 20, type: !231)
!231 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !45, line: 29, baseType: !6)
!232 = !DILocation(line: 20, column: 16, scope: !220)
!233 = !DILocation(line: 20, column: 20, scope: !220)
!234 = !DILocation(line: 21, column: 11, scope: !220)
!235 = !DILocation(line: 22, column: 11, scope: !220)
!236 = !DILocation(line: 23, column: 31, scope: !220)
!237 = !DILocation(line: 23, column: 5, scope: !220)
!238 = !DILocation(line: 24, column: 1, scope: !220)
!239 = distinct !DISubprogram(name: "seqcount_wbegin", scope: !45, file: !45, line: 61, type: !240, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!240 = !DISubroutineType(types: !241)
!241 = !{!231, !242}
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 32)
!243 = !DILocalVariable(name: "sc", arg: 1, scope: !239, file: !45, line: 61, type: !242)
!244 = !DILocation(line: 61, column: 29, scope: !239)
!245 = !DILocalVariable(name: "s", scope: !239, file: !45, line: 63, type: !231)
!246 = !DILocation(line: 63, column: 16, scope: !239)
!247 = !DILocation(line: 63, column: 39, scope: !239)
!248 = !DILocation(line: 63, column: 20, scope: !239)
!249 = !DILocation(line: 64, column: 25, scope: !239)
!250 = !DILocation(line: 64, column: 29, scope: !239)
!251 = !DILocation(line: 64, column: 31, scope: !239)
!252 = !DILocation(line: 64, column: 5, scope: !239)
!253 = !DILocation(line: 65, column: 5, scope: !239)
!254 = !DILocation(line: 66, column: 12, scope: !239)
!255 = !DILocation(line: 66, column: 5, scope: !239)
!256 = distinct !DISubprogram(name: "seqcount_wend", scope: !45, file: !45, line: 75, type: !257, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!257 = !DISubroutineType(types: !258)
!258 = !{null, !242, !231}
!259 = !DILocalVariable(name: "sc", arg: 1, scope: !256, file: !45, line: 75, type: !242)
!260 = !DILocation(line: 75, column: 27, scope: !256)
!261 = !DILocalVariable(name: "s", arg: 2, scope: !256, file: !45, line: 75, type: !231)
!262 = !DILocation(line: 75, column: 42, scope: !256)
!263 = !DILocation(line: 77, column: 25, scope: !256)
!264 = !DILocation(line: 77, column: 29, scope: !256)
!265 = !DILocation(line: 77, column: 31, scope: !256)
!266 = !DILocation(line: 77, column: 5, scope: !256)
!267 = !DILocation(line: 78, column: 1, scope: !256)
!268 = distinct !DISubprogram(name: "reader_cs", scope: !19, file: !19, line: 27, type: !71, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!269 = !DILocalVariable(name: "tid", arg: 1, scope: !268, file: !19, line: 27, type: !6)
!270 = !DILocation(line: 27, column: 21, scope: !268)
!271 = !DILocalVariable(name: "a", scope: !268, file: !19, line: 29, type: !6)
!272 = !DILocation(line: 29, column: 15, scope: !268)
!273 = !DILocalVariable(name: "b", scope: !268, file: !19, line: 30, type: !6)
!274 = !DILocation(line: 30, column: 15, scope: !268)
!275 = !DILocalVariable(name: "s", scope: !268, file: !19, line: 31, type: !231)
!276 = !DILocation(line: 31, column: 16, scope: !268)
!277 = !DILocation(line: 33, column: 5, scope: !268)
!278 = !DILocation(line: 34, column: 13, scope: !279)
!279 = distinct !DILexicalBlock(scope: !268, file: !19, line: 33, column: 14)
!280 = !DILocation(line: 34, column: 11, scope: !279)
!281 = !DILocation(line: 35, column: 13, scope: !279)
!282 = !DILocation(line: 35, column: 11, scope: !279)
!283 = !DILocation(line: 36, column: 13, scope: !279)
!284 = !DILocation(line: 36, column: 11, scope: !279)
!285 = !DILocation(line: 37, column: 5, scope: !279)
!286 = !DILocation(line: 38, column: 5, scope: !268)
!287 = distinct !{!287, !277, !286, !149}
!288 = !DILocation(line: 40, column: 5, scope: !289)
!289 = distinct !DILexicalBlock(scope: !290, file: !19, line: 40, column: 5)
!290 = distinct !DILexicalBlock(scope: !268, file: !19, line: 40, column: 5)
!291 = !DILocation(line: 40, column: 5, scope: !290)
!292 = !DILocation(line: 41, column: 5, scope: !293)
!293 = distinct !DILexicalBlock(scope: !294, file: !19, line: 41, column: 5)
!294 = distinct !DILexicalBlock(scope: !268, file: !19, line: 41, column: 5)
!295 = !DILocation(line: 41, column: 5, scope: !294)
!296 = !DILocation(line: 43, column: 5, scope: !268)
!297 = !DILocation(line: 43, column: 5, scope: !298)
!298 = distinct !DILexicalBlock(scope: !268, file: !19, line: 43, column: 5)
!299 = !DILocation(line: 43, column: 5, scope: !300)
!300 = distinct !DILexicalBlock(scope: !298, file: !19, line: 43, column: 5)
!301 = !DILocation(line: 43, column: 5, scope: !302)
!302 = distinct !DILexicalBlock(scope: !300, file: !19, line: 43, column: 5)
!303 = !DILocation(line: 43, column: 5, scope: !304)
!304 = distinct !DILexicalBlock(scope: !302, file: !19, line: 43, column: 5)
!305 = !DILocation(line: 43, column: 5, scope: !306)
!306 = distinct !DILexicalBlock(scope: !304, file: !19, line: 43, column: 5)
!307 = !DILocation(line: 44, column: 1, scope: !268)
!308 = distinct !DISubprogram(name: "seqcount_rbegin", scope: !45, file: !45, line: 88, type: !240, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!309 = !DILocalVariable(name: "sc", arg: 1, scope: !308, file: !45, line: 88, type: !242)
!310 = !DILocation(line: 88, column: 29, scope: !308)
!311 = !DILocalVariable(name: "s", scope: !308, file: !45, line: 90, type: !231)
!312 = !DILocation(line: 90, column: 16, scope: !308)
!313 = !DILocation(line: 90, column: 39, scope: !308)
!314 = !DILocation(line: 90, column: 20, scope: !308)
!315 = !DILocation(line: 90, column: 43, scope: !308)
!316 = !DILocation(line: 91, column: 12, scope: !308)
!317 = !DILocation(line: 91, column: 5, scope: !308)
!318 = distinct !DISubprogram(name: "seqcount_rend", scope: !45, file: !45, line: 103, type: !319, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!319 = !DISubroutineType(types: !320)
!320 = !{!321, !242, !231}
!321 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !322)
!322 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!323 = !DILocalVariable(name: "sc", arg: 1, scope: !318, file: !45, line: 103, type: !242)
!324 = !DILocation(line: 103, column: 27, scope: !318)
!325 = !DILocalVariable(name: "s", arg: 2, scope: !318, file: !45, line: 103, type: !231)
!326 = !DILocation(line: 103, column: 42, scope: !318)
!327 = !DILocation(line: 105, column: 5, scope: !318)
!328 = !DILocation(line: 106, column: 31, scope: !318)
!329 = !DILocation(line: 106, column: 12, scope: !318)
!330 = !DILocation(line: 106, column: 38, scope: !318)
!331 = !DILocation(line: 106, column: 35, scope: !318)
!332 = !DILocation(line: 106, column: 5, scope: !318)
!333 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !334, file: !334, line: 111, type: !335, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!334 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!335 = !DISubroutineType(types: !336)
!336 = !{!6, !337}
!337 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !338, size: 32)
!338 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !46)
!339 = !DILocalVariable(name: "a", arg: 1, scope: !333, file: !334, line: 111, type: !337)
!340 = !DILocation(line: 111, column: 39, scope: !333)
!341 = !DILocalVariable(name: "val", scope: !333, file: !334, line: 113, type: !6)
!342 = !DILocation(line: 113, column: 15, scope: !333)
!343 = !DILocation(line: 118, column: 19, scope: !333)
!344 = !DILocation(line: 118, column: 22, scope: !333)
!345 = !DILocation(line: 114, column: 5, scope: !333)
!346 = !{i64 393782, i64 393811}
!347 = !DILocation(line: 120, column: 12, scope: !333)
!348 = !DILocation(line: 120, column: 5, scope: !333)
!349 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !334, file: !334, line: 271, type: !350, scopeLine: 272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!350 = !DISubroutineType(types: !351)
!351 = !{null, !352, !6}
!352 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!353 = !DILocalVariable(name: "a", arg: 1, scope: !349, file: !334, line: 271, type: !352)
!354 = !DILocation(line: 271, column: 34, scope: !349)
!355 = !DILocalVariable(name: "v", arg: 2, scope: !349, file: !334, line: 271, type: !6)
!356 = !DILocation(line: 271, column: 47, scope: !349)
!357 = !DILocation(line: 278, column: 19, scope: !349)
!358 = !DILocation(line: 278, column: 31, scope: !349)
!359 = !DILocation(line: 278, column: 34, scope: !349)
!360 = !DILocation(line: 273, column: 5, scope: !349)
!361 = !{i64 398111, i64 398126, i64 398153}
!362 = !DILocation(line: 280, column: 1, scope: !349)
!363 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !334, file: !334, line: 42, type: !61, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!364 = !DILocation(line: 44, column: 5, scope: !363)
!365 = !{i64 391731}
!366 = !DILocation(line: 45, column: 1, scope: !363)
!367 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !334, file: !334, line: 254, type: !350, scopeLine: 255, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!368 = !DILocalVariable(name: "a", arg: 1, scope: !367, file: !334, line: 254, type: !352)
!369 = !DILocation(line: 254, column: 34, scope: !367)
!370 = !DILocalVariable(name: "v", arg: 2, scope: !367, file: !334, line: 254, type: !6)
!371 = !DILocation(line: 254, column: 47, scope: !367)
!372 = !DILocation(line: 261, column: 19, scope: !367)
!373 = !DILocation(line: 261, column: 31, scope: !367)
!374 = !DILocation(line: 261, column: 34, scope: !367)
!375 = !DILocation(line: 256, column: 5, scope: !367)
!376 = !{i64 397636, i64 397658, i64 397685}
!377 = !DILocation(line: 263, column: 1, scope: !367)
!378 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !334, file: !334, line: 93, type: !335, scopeLine: 94, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!379 = !DILocalVariable(name: "a", arg: 1, scope: !378, file: !334, line: 93, type: !337)
!380 = !DILocation(line: 93, column: 39, scope: !378)
!381 = !DILocalVariable(name: "val", scope: !378, file: !334, line: 95, type: !6)
!382 = !DILocation(line: 95, column: 15, scope: !378)
!383 = !DILocation(line: 100, column: 19, scope: !378)
!384 = !DILocation(line: 100, column: 22, scope: !378)
!385 = !DILocation(line: 96, column: 5, scope: !378)
!386 = !{i64 393289, i64 393318}
!387 = !DILocation(line: 102, column: 12, scope: !378)
!388 = !DILocation(line: 102, column: 5, scope: !378)
!389 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !334, file: !334, line: 53, type: !61, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!390 = !DILocation(line: 55, column: 5, scope: !389)
!391 = !{i64 392069}
!392 = !DILocation(line: 56, column: 1, scope: !389)
