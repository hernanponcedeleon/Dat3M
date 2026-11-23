; ModuleID = 'benchmarks/ck/ticketlock.c'
source_filename = "benchmarks/ck/ticketlock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.ck_spinlock_ticket = type { i32, i32 }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !16
@ticket_lock = dso_local global ptr null, align 8, !dbg !36
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !19
@.str.1 = private unnamed_addr constant [27 x i8] c"benchmarks/ck/ticketlock.c\00", align 1, !dbg !25
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !30

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !46 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !50, !DIExpression(), !51)
  %3 = load ptr, ptr @ticket_lock, align 8, !dbg !52
  call void @ck_spinlock_ticket_lock(ptr noundef %3), !dbg !53
  %4 = load i32, ptr @x, align 4, !dbg !54
  %5 = add nsw i32 %4, 1, !dbg !54
  store i32 %5, ptr @x, align 4, !dbg !54
  %6 = load i32, ptr @y, align 4, !dbg !55
  %7 = add nsw i32 %6, 1, !dbg !55
  store i32 %7, ptr @y, align 4, !dbg !55
  %8 = load ptr, ptr @ticket_lock, align 8, !dbg !56
  call void @ck_spinlock_ticket_unlock(ptr noundef %8), !dbg !57
  ret ptr null, !dbg !58
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_ticket_lock(ptr noundef %0) #0 !dbg !59 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !63, !DIExpression(), !64)
    #dbg_declare(ptr %3, !65, !DIExpression(), !66)
  %4 = load ptr, ptr %2, align 8, !dbg !67
  %5 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %4, i32 0, i32 0, !dbg !68
  %6 = call i32 @ck_pr_faa_uint(ptr noundef %5, i32 noundef 1), !dbg !69
  store i32 %6, ptr %3, align 4, !dbg !70
  br label %7, !dbg !71

7:                                                ; preds = %13, %1
  %8 = load ptr, ptr %2, align 8, !dbg !72
  %9 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %8, i32 0, i32 1, !dbg !72
  %10 = call i32 @ck_pr_md_load_uint(ptr noundef %9), !dbg !72
  %11 = load i32, ptr %3, align 4, !dbg !73
  %12 = icmp ne i32 %10, %11, !dbg !74
  br i1 %12, label %13, label %14, !dbg !71

13:                                               ; preds = %7
  call void @ck_pr_stall(), !dbg !75
  br label %7, !dbg !71, !llvm.loop !76

14:                                               ; preds = %7
  call void @ck_pr_fence_lock(), !dbg !79
  ret void, !dbg !80
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_ticket_unlock(ptr noundef %0) #0 !dbg !81 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !82, !DIExpression(), !83)
    #dbg_declare(ptr %3, !84, !DIExpression(), !85)
  call void @ck_pr_fence_unlock(), !dbg !86
  %4 = load ptr, ptr %2, align 8, !dbg !87
  %5 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %4, i32 0, i32 1, !dbg !87
  %6 = call i32 @ck_pr_md_load_uint(ptr noundef %5), !dbg !87
  store i32 %6, ptr %3, align 4, !dbg !88
  %7 = load ptr, ptr %2, align 8, !dbg !89
  %8 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %7, i32 0, i32 1, !dbg !89
  %9 = load i32, ptr %3, align 4, !dbg !89
  %10 = add i32 %9, 1, !dbg !89
  call void @ck_pr_md_store_uint(ptr noundef %8, i32 noundef %10), !dbg !89
  ret void, !dbg !90
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !91 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !94, !DIExpression(), !101)
    #dbg_declare(ptr %3, !102, !DIExpression(), !103)
  %4 = call noalias ptr @malloc(i64 noundef 8) #6, !dbg !104
  store ptr %4, ptr @ticket_lock, align 8, !dbg !105
  %5 = load ptr, ptr @ticket_lock, align 8, !dbg !106
  call void @ck_spinlock_ticket_init(ptr noundef %5), !dbg !107
  store i32 0, ptr %3, align 4, !dbg !108
  br label %6, !dbg !110

6:                                                ; preds = %17, %0
  %7 = load i32, ptr %3, align 4, !dbg !111
  %8 = icmp slt i32 %7, 3, !dbg !113
  br i1 %8, label %9, label %20, !dbg !114

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !115
  %11 = sext i32 %10 to i64, !dbg !118
  %12 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %11, !dbg !118
  %13 = call i32 @pthread_create(ptr noundef %12, ptr noundef null, ptr noundef @run, ptr noundef null) #7, !dbg !119
  %14 = icmp ne i32 %13, 0, !dbg !120
  br i1 %14, label %15, label %16, !dbg !121

15:                                               ; preds = %9
  call void @exit(i32 noundef 1) #8, !dbg !122
  unreachable, !dbg !122

16:                                               ; preds = %9
  br label %17, !dbg !124

17:                                               ; preds = %16
  %18 = load i32, ptr %3, align 4, !dbg !125
  %19 = add nsw i32 %18, 1, !dbg !125
  store i32 %19, ptr %3, align 4, !dbg !125
  br label %6, !dbg !126, !llvm.loop !127

20:                                               ; preds = %6
  store i32 0, ptr %3, align 4, !dbg !129
  br label %21, !dbg !131

21:                                               ; preds = %33, %20
  %22 = load i32, ptr %3, align 4, !dbg !132
  %23 = icmp slt i32 %22, 3, !dbg !134
  br i1 %23, label %24, label %36, !dbg !135

24:                                               ; preds = %21
  %25 = load i32, ptr %3, align 4, !dbg !136
  %26 = sext i32 %25 to i64, !dbg !139
  %27 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %26, !dbg !139
  %28 = load i64, ptr %27, align 8, !dbg !139
  %29 = call i32 @pthread_join(i64 noundef %28, ptr noundef null), !dbg !140
  %30 = icmp ne i32 %29, 0, !dbg !141
  br i1 %30, label %31, label %32, !dbg !142

31:                                               ; preds = %24
  call void @exit(i32 noundef 1) #8, !dbg !143
  unreachable, !dbg !143

32:                                               ; preds = %24
  br label %33, !dbg !145

33:                                               ; preds = %32
  %34 = load i32, ptr %3, align 4, !dbg !146
  %35 = add nsw i32 %34, 1, !dbg !146
  store i32 %35, ptr %3, align 4, !dbg !146
  br label %21, !dbg !147, !llvm.loop !148

36:                                               ; preds = %21
  %37 = load i32, ptr @x, align 4, !dbg !150
  %38 = icmp eq i32 %37, 3, !dbg !150
  br i1 %38, label %39, label %43, !dbg !150

39:                                               ; preds = %36
  %40 = load i32, ptr @y, align 4, !dbg !150
  %41 = icmp eq i32 %40, 3, !dbg !150
  br i1 %41, label %42, label %43, !dbg !153

42:                                               ; preds = %39
  br label %44, !dbg !153

43:                                               ; preds = %39, %36
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 50, ptr noundef @__PRETTY_FUNCTION__.main) #9, !dbg !150
  unreachable, !dbg !150

44:                                               ; preds = %42
  %45 = load ptr, ptr @ticket_lock, align 8, !dbg !154
  call void @free(ptr noundef %45) #7, !dbg !155
  ret i32 0, !dbg !156
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_ticket_init(ptr noundef %0) #0 !dbg !157 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !158, !DIExpression(), !159)
  %3 = load ptr, ptr %2, align 8, !dbg !160
  %4 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %3, i32 0, i32 0, !dbg !161
  store i32 0, ptr %4, align 4, !dbg !162
  %5 = load ptr, ptr %2, align 8, !dbg !163
  %6 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %5, i32 0, i32 1, !dbg !164
  store i32 0, ptr %6, align 4, !dbg !165
  call void @ck_pr_barrier(), !dbg !166
  ret void, !dbg !167
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #3

declare i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #5

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_faa_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !168 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !172, !DIExpression(), !173)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !174, !DIExpression(), !173)
    #dbg_declare(ptr %5, !175, !DIExpression(), !173)
    #dbg_declare(ptr %6, !176, !DIExpression(), !173)
    #dbg_declare(ptr %7, !177, !DIExpression(), !173)
  %8 = load ptr, ptr %3, align 8, !dbg !173
  %9 = load i32, ptr %4, align 4, !dbg !173
  %10 = call { i32, i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$3]\0Aadd ${1:w}, ${4:w}, ${0:w}\0Astxr ${2:w}, ${1:w}, [$3]\0Acbnz ${2:w}, 1b\0A", "=&r,=&r,=&r,r,r,~{memory},~{cc}"(ptr %8, i32 %9) #7, !dbg !173, !srcloc !178
  %11 = extractvalue { i32, i32, i32 } %10, 0, !dbg !173
  %12 = extractvalue { i32, i32, i32 } %10, 1, !dbg !173
  %13 = extractvalue { i32, i32, i32 } %10, 2, !dbg !173
  store i32 %11, ptr %5, align 4, !dbg !173
  store i32 %12, ptr %6, align 4, !dbg !173
  store i32 %13, ptr %7, align 4, !dbg !173
  %14 = load i32, ptr %5, align 4, !dbg !173
  ret i32 %14, !dbg !173
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !179 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !185, !DIExpression(), !186)
    #dbg_declare(ptr %3, !187, !DIExpression(), !186)
  store i64 0, ptr %3, align 8, !dbg !186
  %4 = load ptr, ptr %2, align 8, !dbg !186
  %5 = call i64 asm sideeffect "ldr ${0:w}, [$1]\0A", "=r,r,~{memory}"(ptr %4) #7, !dbg !186, !srcloc !189
  store i64 %5, ptr %3, align 8, !dbg !186
  %6 = load i64, ptr %3, align 8, !dbg !186
  %7 = trunc i64 %6 to i32, !dbg !186
  ret i32 %7, !dbg !186
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !190 {
  call void asm sideeffect "", "~{memory}"() #7, !dbg !193, !srcloc !194
  ret void, !dbg !195
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 !dbg !196 {
  call void @ck_pr_fence_strict_lock(), !dbg !198
  ret void, !dbg !198
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 !dbg !199 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #7, !dbg !200, !srcloc !201
  ret void, !dbg !200
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 !dbg !202 {
  call void @ck_pr_fence_strict_unlock(), !dbg !203
  ret void, !dbg !203
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !204 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !207, !DIExpression(), !208)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !209, !DIExpression(), !208)
  %5 = load ptr, ptr %3, align 8, !dbg !208
  %6 = load ptr, ptr %3, align 8, !dbg !208
  %7 = load i32, ptr %4, align 4, !dbg !208
  call void asm sideeffect "str ${2:w}, [$1]", "=*m,r,r,~{memory}"(ptr elementtype(i32) %5, ptr %6, i32 %7) #7, !dbg !208, !srcloc !210
  ret void, !dbg !208
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !211 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #7, !dbg !212, !srcloc !213
  ret void, !dbg !212
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !214 {
  call void asm sideeffect "", "~{memory}"() #7, !dbg !216, !srcloc !217
  ret void, !dbg !218
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { nounwind }
attributes #8 = { noreturn nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!38, !39, !40, !41, !42, !43, !44}
!llvm.ident = !{!45}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 10, type: !18, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !15, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/ticketlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "2e42b97c575f8696a63db17614240b11")
!4 = !{!5, !6, !12, !14}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_ticket_t", file: !8, line: 195, baseType: !9)
!8 = !DIFile(filename: "ck/include/spinlock/ticket.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c308b76e8f50dc3a0a4f98ae540c37c4")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_ticket", file: !8, line: 191, size: 64, elements: !10)
!10 = !{!11, !13}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !9, file: !8, line: 192, baseType: !12, size: 32)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !9, file: !8, line: 193, baseType: !12, size: 32, offset: 32)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!15 = !{!0, !16, !19, !25, !30, !36}
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression())
!17 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 10, type: !18, isLocal: false, isDefinition: true)
!18 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 50, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 248, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 31)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !3, line: 50, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 216, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 27)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !3, line: 50, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 88, elements: !34)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!34 = !{!35}
!35 = !DISubrange(count: 11)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "ticket_lock", scope: !2, file: !3, line: 11, type: !6, isLocal: false, isDefinition: true)
!38 = !{i32 7, !"Dwarf Version", i32 5}
!39 = !{i32 2, !"Debug Info Version", i32 3}
!40 = !{i32 1, !"wchar_size", i32 4}
!41 = !{i32 8, !"PIC Level", i32 2}
!42 = !{i32 7, !"PIE Level", i32 2}
!43 = !{i32 7, !"uwtable", i32 2}
!44 = !{i32 7, !"frame-pointer", i32 1}
!45 = !{!"Debian clang version 19.1.7 (3+b1)"}
!46 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 13, type: !47, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !49)
!47 = !DISubroutineType(types: !48)
!48 = !{!5, !5}
!49 = !{}
!50 = !DILocalVariable(name: "arg", arg: 1, scope: !46, file: !3, line: 13, type: !5)
!51 = !DILocation(line: 13, column: 17, scope: !46)
!52 = !DILocation(line: 16, column: 29, scope: !46)
!53 = !DILocation(line: 16, column: 5, scope: !46)
!54 = !DILocation(line: 18, column: 6, scope: !46)
!55 = !DILocation(line: 19, column: 6, scope: !46)
!56 = !DILocation(line: 21, column: 31, scope: !46)
!57 = !DILocation(line: 21, column: 5, scope: !46)
!58 = !DILocation(line: 23, column: 5, scope: !46)
!59 = distinct !DISubprogram(name: "ck_spinlock_ticket_lock", scope: !8, file: !8, line: 222, type: !60, scopeLine: 223, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !49)
!60 = !DISubroutineType(types: !61)
!61 = !{null, !62}
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!63 = !DILocalVariable(name: "ticket", arg: 1, scope: !59, file: !8, line: 222, type: !62)
!64 = !DILocation(line: 222, column: 52, scope: !59)
!65 = !DILocalVariable(name: "request", scope: !59, file: !8, line: 224, type: !12)
!66 = !DILocation(line: 224, column: 15, scope: !59)
!67 = !DILocation(line: 227, column: 28, scope: !59)
!68 = !DILocation(line: 227, column: 36, scope: !59)
!69 = !DILocation(line: 227, column: 12, scope: !59)
!70 = !DILocation(line: 227, column: 10, scope: !59)
!71 = !DILocation(line: 234, column: 2, scope: !59)
!72 = !DILocation(line: 234, column: 9, scope: !59)
!73 = !DILocation(line: 234, column: 47, scope: !59)
!74 = !DILocation(line: 234, column: 44, scope: !59)
!75 = !DILocation(line: 235, column: 3, scope: !59)
!76 = distinct !{!76, !71, !77, !78}
!77 = !DILocation(line: 235, column: 15, scope: !59)
!78 = !{!"llvm.loop.mustprogress"}
!79 = !DILocation(line: 237, column: 2, scope: !59)
!80 = !DILocation(line: 238, column: 2, scope: !59)
!81 = distinct !DISubprogram(name: "ck_spinlock_ticket_unlock", scope: !8, file: !8, line: 271, type: !60, scopeLine: 272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !49)
!82 = !DILocalVariable(name: "ticket", arg: 1, scope: !81, file: !8, line: 271, type: !62)
!83 = !DILocation(line: 271, column: 54, scope: !81)
!84 = !DILocalVariable(name: "update", scope: !81, file: !8, line: 273, type: !12)
!85 = !DILocation(line: 273, column: 15, scope: !81)
!86 = !DILocation(line: 275, column: 2, scope: !81)
!87 = !DILocation(line: 282, column: 11, scope: !81)
!88 = !DILocation(line: 282, column: 9, scope: !81)
!89 = !DILocation(line: 283, column: 2, scope: !81)
!90 = !DILocation(line: 284, column: 2, scope: !81)
!91 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 26, type: !92, scopeLine: 27, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !49)
!92 = !DISubroutineType(types: !93)
!93 = !{!18}
!94 = !DILocalVariable(name: "threads", scope: !91, file: !3, line: 28, type: !95)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !96, size: 192, elements: !99)
!96 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !97, line: 27, baseType: !98)
!97 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!98 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!99 = !{!100}
!100 = !DISubrange(count: 3)
!101 = !DILocation(line: 28, column: 15, scope: !91)
!102 = !DILocalVariable(name: "i", scope: !91, file: !3, line: 29, type: !18)
!103 = !DILocation(line: 29, column: 9, scope: !91)
!104 = !DILocation(line: 31, column: 43, scope: !91)
!105 = !DILocation(line: 31, column: 17, scope: !91)
!106 = !DILocation(line: 32, column: 29, scope: !91)
!107 = !DILocation(line: 32, column: 5, scope: !91)
!108 = !DILocation(line: 34, column: 12, scope: !109)
!109 = distinct !DILexicalBlock(scope: !91, file: !3, line: 34, column: 5)
!110 = !DILocation(line: 34, column: 10, scope: !109)
!111 = !DILocation(line: 34, column: 17, scope: !112)
!112 = distinct !DILexicalBlock(scope: !109, file: !3, line: 34, column: 5)
!113 = !DILocation(line: 34, column: 19, scope: !112)
!114 = !DILocation(line: 34, column: 5, scope: !109)
!115 = !DILocation(line: 36, column: 37, scope: !116)
!116 = distinct !DILexicalBlock(scope: !117, file: !3, line: 36, column: 13)
!117 = distinct !DILexicalBlock(scope: !112, file: !3, line: 35, column: 5)
!118 = !DILocation(line: 36, column: 29, scope: !116)
!119 = !DILocation(line: 36, column: 13, scope: !116)
!120 = !DILocation(line: 36, column: 58, scope: !116)
!121 = !DILocation(line: 36, column: 13, scope: !117)
!122 = !DILocation(line: 38, column: 13, scope: !123)
!123 = distinct !DILexicalBlock(scope: !116, file: !3, line: 37, column: 9)
!124 = !DILocation(line: 40, column: 5, scope: !117)
!125 = !DILocation(line: 34, column: 32, scope: !112)
!126 = !DILocation(line: 34, column: 5, scope: !112)
!127 = distinct !{!127, !114, !128, !78}
!128 = !DILocation(line: 40, column: 5, scope: !109)
!129 = !DILocation(line: 42, column: 12, scope: !130)
!130 = distinct !DILexicalBlock(scope: !91, file: !3, line: 42, column: 5)
!131 = !DILocation(line: 42, column: 10, scope: !130)
!132 = !DILocation(line: 42, column: 17, scope: !133)
!133 = distinct !DILexicalBlock(scope: !130, file: !3, line: 42, column: 5)
!134 = !DILocation(line: 42, column: 19, scope: !133)
!135 = !DILocation(line: 42, column: 5, scope: !130)
!136 = !DILocation(line: 44, column: 34, scope: !137)
!137 = distinct !DILexicalBlock(scope: !138, file: !3, line: 44, column: 13)
!138 = distinct !DILexicalBlock(scope: !133, file: !3, line: 43, column: 5)
!139 = !DILocation(line: 44, column: 26, scope: !137)
!140 = !DILocation(line: 44, column: 13, scope: !137)
!141 = !DILocation(line: 44, column: 44, scope: !137)
!142 = !DILocation(line: 44, column: 13, scope: !138)
!143 = !DILocation(line: 46, column: 13, scope: !144)
!144 = distinct !DILexicalBlock(scope: !137, file: !3, line: 45, column: 9)
!145 = !DILocation(line: 48, column: 5, scope: !138)
!146 = !DILocation(line: 42, column: 32, scope: !133)
!147 = !DILocation(line: 42, column: 5, scope: !133)
!148 = distinct !{!148, !135, !149, !78}
!149 = !DILocation(line: 48, column: 5, scope: !130)
!150 = !DILocation(line: 50, column: 5, scope: !151)
!151 = distinct !DILexicalBlock(scope: !152, file: !3, line: 50, column: 5)
!152 = distinct !DILexicalBlock(scope: !91, file: !3, line: 50, column: 5)
!153 = !DILocation(line: 50, column: 5, scope: !152)
!154 = !DILocation(line: 52, column: 10, scope: !91)
!155 = !DILocation(line: 52, column: 5, scope: !91)
!156 = !DILocation(line: 54, column: 5, scope: !91)
!157 = distinct !DISubprogram(name: "ck_spinlock_ticket_init", scope: !8, file: !8, line: 200, type: !60, scopeLine: 201, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !49)
!158 = !DILocalVariable(name: "ticket", arg: 1, scope: !157, file: !8, line: 200, type: !62)
!159 = !DILocation(line: 200, column: 52, scope: !157)
!160 = !DILocation(line: 203, column: 2, scope: !157)
!161 = !DILocation(line: 203, column: 10, scope: !157)
!162 = !DILocation(line: 203, column: 15, scope: !157)
!163 = !DILocation(line: 204, column: 2, scope: !157)
!164 = !DILocation(line: 204, column: 10, scope: !157)
!165 = !DILocation(line: 204, column: 19, scope: !157)
!166 = !DILocation(line: 205, column: 2, scope: !157)
!167 = !DILocation(line: 207, column: 2, scope: !157)
!168 = distinct !DISubprogram(name: "ck_pr_faa_uint", scope: !169, file: !169, line: 343, type: !170, scopeLine: 343, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !49)
!169 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "160d18a1868c18992404828503f926eb")
!170 = !DISubroutineType(types: !171)
!171 = !{!12, !14, !12}
!172 = !DILocalVariable(name: "target", arg: 1, scope: !168, file: !169, line: 343, type: !14)
!173 = !DILocation(line: 343, column: 1, scope: !168)
!174 = !DILocalVariable(name: "delta", arg: 2, scope: !168, file: !169, line: 343, type: !12)
!175 = !DILocalVariable(name: "previous", scope: !168, file: !169, line: 343, type: !12)
!176 = !DILocalVariable(name: "r", scope: !168, file: !169, line: 343, type: !12)
!177 = !DILocalVariable(name: "tmp", scope: !168, file: !169, line: 343, type: !12)
!178 = !{i64 2147846157, i64 2147846269, i64 2147846331, i64 2147846399}
!179 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !180, file: !180, line: 123, type: !181, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !49)
!180 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "541343f389e38ab223846ef61e08c7c6")
!181 = !DISubroutineType(types: !182)
!182 = !{!12, !183}
!183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !184, size: 64)
!184 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !12)
!185 = !DILocalVariable(name: "target", arg: 1, scope: !179, file: !180, line: 123, type: !183)
!186 = !DILocation(line: 123, column: 1, scope: !179)
!187 = !DILocalVariable(name: "r", scope: !179, file: !180, line: 123, type: !188)
!188 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!189 = !{i64 2147722519}
!190 = distinct !DISubprogram(name: "ck_pr_stall", scope: !180, file: !180, line: 50, type: !191, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!191 = !DISubroutineType(types: !192)
!192 = !{null}
!193 = !DILocation(line: 53, column: 2, scope: !190)
!194 = !{i64 223741}
!195 = !DILocation(line: 54, column: 2, scope: !190)
!196 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !197, file: !197, line: 122, type: !191, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!197 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!198 = !DILocation(line: 122, column: 1, scope: !196)
!199 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !180, file: !180, line: 81, type: !191, scopeLine: 81, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!200 = !DILocation(line: 81, column: 1, scope: !199)
!201 = !{i64 2147720041}
!202 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !197, file: !197, line: 123, type: !191, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!203 = !DILocation(line: 123, column: 1, scope: !202)
!204 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !180, file: !180, line: 168, type: !205, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !49)
!205 = !DISubroutineType(types: !206)
!206 = !{null, !14, !12}
!207 = !DILocalVariable(name: "target", arg: 1, scope: !204, file: !180, line: 168, type: !14)
!208 = !DILocation(line: 168, column: 1, scope: !204)
!209 = !DILocalVariable(name: "v", arg: 2, scope: !204, file: !180, line: 168, type: !12)
!210 = !{i64 2147726206}
!211 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !180, file: !180, line: 82, type: !191, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!212 = !DILocation(line: 82, column: 1, scope: !211)
!213 = !{i64 2147720298}
!214 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !215, file: !215, line: 37, type: !191, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!215 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!216 = !DILocation(line: 40, column: 2, scope: !214)
!217 = !{i64 377467}
!218 = !DILocation(line: 41, column: 2, scope: !214)
