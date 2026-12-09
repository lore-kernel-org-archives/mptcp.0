Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810448;
	b=JJNiZH1FOPJQP7ZOf2/SrwPN4wMUTTG22glafUdOAUgj8scc547jUpJz3KpktH+Y46Rt
	 cnqz5KMbNpdHORWnkUKYnXFSpeh+vT4WkoDbDvDDOX7MCw/jIxAFFNZICdl1rzEF0b3ew
	 uoavZE0oliDs5nFbENNe3hJXDCg3x+0TW77Ybq1gth/iEpZnQ5p7HZY823FQB5fULqnoK
	 vfMWwiz3122gz2nYkyZCAoxJo+YDbe5IUUBKOkK1seUI6L0NzYbq868lpM4e4xcLYNs7N
	 awAd5EmDuaVh9SiEPakmERNcUMGg2NMycrrI8XOFpi9GJ/SsGHDeTWJwXRxyRAh4YJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810448;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=TFQ6KJrLDIUJ5EWwB0CDY9B0ncQAOYVKgCHq8ZpjORU=;
	b=1qAiq5k94JQFjpjm3zaiMFiq+4gcy2HmGBXyzoofjEJ4Ptq18fMzZu8adXlRSlvq90zx
	 tGk/Z2zSsBIy/DeSj+O9/qeF9FssMMgkavyr4vbMhSMlilWRcquJYuY87bPXbTmS1T1vX
	 EM9swCKfnCh0XgKqCUQtMVUAYZrUZ9FbVyjrbHAdJ1SOd6Yyu2AKDQ4Y/OlmTNjtarYkj
	 qRLJxQbRPF1uizdC0d4/Sa0Y4mfy1jJQL5U575K2BKsz66IeiIRtHoeDjRZ9JhCgJ2m4z
	 tysRembz1ZKlP5wboNCnFEtcgj385uFOeRSYsF7HBcL0i8Bb3vMCxdSbq1+Q43zK9Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.52
Received: from sender6-of-o52.zoho.com (sender6-of-o52.zoho.com [165.173.180.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE34606A32D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 10:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE34606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1796810439; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=i4pOiDeRqqH4/nJNIV5dEeSBhLt6Hqzl8bYr4SLnD6vzglX1EvW3iYcbiRx3L5/q7VNrnmrtftNPos/KeAWhTDPWtyDbVie8ruQOAcoIDAj32+S1HchGBqYEawQdQbfRi2TGIFF2HfCrBkPAYymnjPCHC8nl9W0F3+kWV/MxS2E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796810439; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=TFQ6KJrLDIUJ5EWwB0CDY9B0ncQAOYVKgCHq8ZpjORU=; 
	b=V+SLeeuQ7ebPXMhRMB336nWSM1PnLfHp8aDH3GJ8gv6OYXLBcSrWfwlGfbttj4yUUYlQ1CVaufiB+Nhbt0GnzNDJrw1MY1DE+sBy1pR1vFBsz6mSkLFP9uTmI6oiO11A4gGLX38Fua1VqtLRHJsI0ZnYOxdbjI/uciqCFHfL9rc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=kalpan.jani@mpiricsoftware.com;
	dmarc=pass header.from=<kalpan.jani@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=bP3KvPC3BoHbhxbSvhBMiDKRHgd9DdjXnet1cchOoNljiwTj1Tqb0lSmNd9Qm162WUSoYNuaW0LEalpPKTFe5JF8lqiTlCnG1lsVbP3IWEZi0NqXmpsPZB59w9By6QefuPPr3Vt5cwLvY69JXQPovp1qx4L25QAAVE7jlqD5vOA=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=TFQ6KJrLDIUJ5EWwB0CDY9B0ncQAOYVKgCHq8ZpjORU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796810436323779.5570070369113;
	Wed, 9 Dec 2026 02:00:36 -0800 (PST)
From: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
To: mptcp@lists.linux.dev
Cc: shardul.b@mpiricsoftware.com,
	janak@mpiric.us,
	kalpanjani009@gmail.com,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Subject: [PATCH mptcp-next v9 2/2] selftests/bpf: add MPTCP subflow test support
Date: Wed,  9 Dec 2026 15:30:09 +0530
Message-ID: <20261209100009.1798191-3-kalpan.jani@mpiricsoftware.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209100009.1798191-1-kalpan.jani@mpiricsoftware.com>
References: <20261209100009.1798191-1-kalpan.jani@mpiricsoftware.com>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

Add declarations for the MPTCP subflow iterator kfuncs to the BPF
selftest header.

Update the burst scheduler test to track the best active and backup
subflows independently. Prefer an active subflow when available and
select the best backup subflow only when no active subflow exists.
---
 tools/testing/selftests/bpf/progs/mptcp_bpf.h | 11 ++++++
 .../selftests/bpf/progs/mptcp_bpf_burst.c     | 37 +++++++++----------
 2 files changed, 28 insertions(+), 20 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/mptcp_bpf.h b/tools/testing/selftests/bpf/progs/mptcp_bpf.h
index de450b2eaf0f..fae31ecc10fb 100644
--- a/tools/testing/selftests/bpf/progs/mptcp_bpf.h
+++ b/tools/testing/selftests/bpf/progs/mptcp_bpf.h
@@ -49,4 +49,15 @@ bpf_mptcp_subflow_tcp_sock(const struct mptcp_subflow_context *subflow) __ksym;
 extern void mptcp_subflow_set_scheduled(struct mptcp_subflow_context *subflow,
 					bool scheduled) __ksym;
 
+/* MPTCP subflow iterator kfuncs */
+extern int
+bpf_iter_mptcp_subflow_new(struct bpf_iter_mptcp_subflow *it,
+			   struct sock *sk) __ksym;
+
+extern struct mptcp_subflow_context *
+bpf_iter_mptcp_subflow_next(struct bpf_iter_mptcp_subflow *it) __ksym;
+
+extern void
+bpf_iter_mptcp_subflow_destroy(struct bpf_iter_mptcp_subflow *it) __ksym;
+
 #endif
diff --git a/tools/testing/selftests/bpf/progs/mptcp_bpf_burst.c b/tools/testing/selftests/bpf/progs/mptcp_bpf_burst.c
index 3d512b0efe6f..3d4ce0b4cce8 100644
--- a/tools/testing/selftests/bpf/progs/mptcp_bpf_burst.c
+++ b/tools/testing/selftests/bpf/progs/mptcp_bpf_burst.c
@@ -9,15 +9,6 @@ char _license[] SEC("license") = "GPL";
 
 #define MPTCP_SEND_BURST_SIZE	65428
 
-struct bpf_subflow_send_info {
-	struct mptcp_subflow_context *subflow;
-	u64 linger_time;
-};
-
-#define SSK_MODE_ACTIVE	0
-#define SSK_MODE_BACKUP	1
-#define SSK_MODE_MAX	2
-
 #define min(a, b) ((a) < (b) ? (a) : (b))
 #define RB_EMPTY_ROOT(root)  (READ_ONCE((root)->rb_node) == NULL)
 
@@ -61,19 +52,18 @@ void BPF_PROG(mptcp_sched_burst_release, struct mptcp_sock *msk)
 SEC("struct_ops")
 int BPF_PROG(bpf_burst_get_send, struct mptcp_sock *msk)
 {
-	struct bpf_subflow_send_info send_info[SSK_MODE_MAX];
 	struct mptcp_subflow_context *subflow;
+	struct mptcp_subflow_context *active_subflow = NULL;
+	struct mptcp_subflow_context *backup_subflow = NULL;
 	struct sock *sk = (struct sock *)msk;
 	__u32 pace, burst, wmem;
-	int i, nr_active = 0;
+	int nr_active = 0;
 	__u64 linger_time;
+	__u64 active_linger_time = -1;
+	__u64 backup_linger_time = -1;
 	struct sock *ssk;
 
 	/* pick the subflow with the lower wmem/wspace ratio */
-	for (i = 0; i < SSK_MODE_MAX; ++i) {
-		send_info[i].subflow = NULL;
-		send_info[i].linger_time = -1;
-	}
 
 	bpf_for_each(mptcp_subflow, subflow, sk) {
 		bool backup = subflow->backup || subflow->request_bkup;
@@ -93,18 +83,25 @@ int BPF_PROG(bpf_burst_get_send, struct mptcp_sock *msk)
 		}
 
 		linger_time = div_u64((__u64)ssk->sk_wmem_queued << 32, pace);
-		if (linger_time < send_info[backup].linger_time) {
-			send_info[backup].subflow = subflow;
-			send_info[backup].linger_time = linger_time;
+		if (backup) {
+			if (linger_time < backup_linger_time) {
+				backup_subflow = subflow;
+				backup_linger_time = linger_time;
+			}
+		} else {
+			if (linger_time < active_linger_time) {
+				active_subflow = subflow;
+				active_linger_time = linger_time;
+			}
 		}
 	}
 	mptcp_set_timeout(sk);
 
 	/* pick the best backup if no other subflow is active */
 	if (!nr_active)
-		send_info[SSK_MODE_ACTIVE].subflow = send_info[SSK_MODE_BACKUP].subflow;
+		active_subflow = backup_subflow;
 
-	subflow = send_info[SSK_MODE_ACTIVE].subflow;
+	subflow = active_subflow;
 	if (!subflow || !bpf_sk_stream_memory_free(subflow))
 		return -1;
 
