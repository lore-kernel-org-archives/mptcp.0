Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932338;
	b=hLVUFa+H5LAr3QUa05vGr5Kb31flyUxKMFUHqQFt6SK9eH1PwHnE4vPzADN+AxU2HJhu
	 d8gqSfmvmdxroOhMm59Vmxwf/hf1cGEaGJfftoAgcVa00ncFLGsm3oxHbWdTjR/UUrF/w
	 PYD0IPu+cmCuL8qWQ18jC78mAum6WmK9wasL5nIRtjXMsoZGSPnvxuajLHsiYQz3lkswl
	 OyQxj0kwY5YyIYzJwb6HTFII8K5RweTNRCof00EEu/7/S59CrWKNfOptyfv2ceMl9skQ6
	 ctTLL4kXzluv1doS3r5yOzQofahY5Lf+o37sOXzw557Db4XzkSUwxonjW0D/BuEBb9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932338;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wjkRFEZ/9zdWbott8EyVNHkdbSiFd5QW23LJhBmY8N4=;
	b=t8vdslos3C/BnkFeB+BHaVQ9bmuIMRjS1A1DvgKpUduihZDHhFoJFF3YxuOx51y3lYU/
	 wbfJT6t3PRWA9Qh9vV+iKkeUYSYf/lZa7zNbdOhwaTA0GYXoq7ASSjjS4Djp4H1FElzZL
	 OgOu0wXV9VXDJN8Vt1Yx7YZeAGjTkEkirndWiAkjwep8J8/QGbaD6VZPiFzJsCjDodDiZ
	 kbqo43Ta6k3UuJ/MdMuY55A7gP09B6r+vswU12oPvsybzV+DvfYcAdZvVn1yVnH6sbENX
	 VOPus+yT8Q0FlWnqD0CLZZhnEQCsBcuKOJo4wHF4NMmElwiDoIay1QsKJcrNrjt5bTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lA09lwFm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB78A606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lA09lwFm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14F0B1F000DA
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932338;
	bh=wjkRFEZ/9zdWbott8EyVNHkdbSiFd5QW23LJhBmY8N4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=lA09lwFmvmvhz3pTOINjIxDngzSLPZ61APYQcc7De/Kmuyj1RaZcQAUqQzm2jWEM8
	 OQGq0QY7rNvXbdmN9e6ei4ABU3OShoP/wrvwzLzG/woZs++PfgzgnbtrJ1gFDibXw1
	 qr0bN0nl+URNvPVAeO+O/4dXim/3RN2SoyN4rbaa7tGFxrwTlkH5MecvB7VH3w7umD
	 5lQh0y3s+3FeluDiTpCPdofLwKBAJxLL/zPJL47jp9i3wssExLw1xvCQIMv/amOADL
	 Y5Xaq4xA0nn17BR105Wh+6+emYYyS0HoojkUWgaFchT5ccUedcIxWjO3D6tdOiJBxT
	 uUwkvQfdescCg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v19 4/7] mptcp: annotate lockless accesses to setsockopt_seq
Date: Tue, 22 Dec 2026 17:38:47 +0800
Message-ID: <0ab9b94bf985f60c655eef8d1af9d5bca93a72ec.1797932095.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797932095.git.geliang@kernel.org>
References: <cover.1797932095.git.geliang@kernel.org>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

The listener msk is not locked in subflow_syn_recv_sock(). A setsockopt()
on it can race with the ctx->setsockopt_seq init and the setsockopt_seq
copy in mptcp_sk_clone_init(). Use READ_ONCE() for both reads.

In mptcp_sockopt_sync_locked(), the subflow setsockopt_seq is read
locklessly. Use WRITE_ONCE() for all its stores, and for the msk store in
sockopt_seq_inc().

No functional change intended.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c |  2 +-
 net/mptcp/sockopt.c  | 11 ++++++-----
 net/mptcp/subflow.c  |  2 +-
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 2558493c9873..ac40432fe895 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4431,7 +4431,7 @@ struct sock *mptcp_sk_clone_init(const struct sock *sk,
 	WRITE_ONCE(msk->snd_nxt, msk->write_seq);
 	WRITE_ONCE(msk->snd_una, msk->write_seq);
 	WRITE_ONCE(msk->wnd_end, msk->snd_nxt + tcp_sk(ssk)->snd_wnd);
-	msk->setsockopt_seq = mptcp_sk(sk)->setsockopt_seq;
+	msk->setsockopt_seq = READ_ONCE(mptcp_sk(sk)->setsockopt_seq);
 	mptcp_init_sched(msk, mptcp_sk(sk)->sched);
 
 	/* passive msk is created after the first/MPC subflow */
diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index 922f6ae5c80c..76d87e5444a9 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -61,7 +61,8 @@ static void sockopt_seq_inc(struct mptcp_sock *msk)
 {
 	u32 seq = (msk->setsockopt_seq + 1) & 0x00ffffff;
 
-	msk->setsockopt_seq = sockopt_seq_reset((struct sock *)msk) + seq;
+	WRITE_ONCE(msk->setsockopt_seq,
+		   sockopt_seq_reset((struct sock *)msk) + seq);
 }
 
 static int mptcp_get_int_option(struct mptcp_sock *msk, sockptr_t optval,
@@ -128,7 +129,7 @@ static void mptcp_sol_socket_sync_intval(struct mptcp_sock *msk, int optname, in
 			break;
 		}
 
-		subflow->setsockopt_seq = msk->setsockopt_seq;
+		WRITE_ONCE(subflow->setsockopt_seq, msk->setsockopt_seq);
 		unlock_sock_fast(ssk, slow);
 	}
 
@@ -298,7 +299,7 @@ static int mptcp_setsockopt_sol_socket_linger(struct mptcp_sock *msk, sockptr_t
 			sock_set_flag(ssk, SOCK_LINGER);
 		}
 
-		subflow->setsockopt_seq = msk->setsockopt_seq;
+		WRITE_ONCE(subflow->setsockopt_seq, msk->setsockopt_seq);
 		unlock_sock_fast(ssk, slow);
 	}
 
@@ -715,7 +716,7 @@ static int mptcp_setsockopt_sol_tcp_congestion(struct mptcp_sock *msk, sockptr_t
 		err = tcp_set_congestion_control(ssk, name, true, cap_net_admin);
 		if (err < 0 && ret == 0)
 			ret = err;
-		subflow->setsockopt_seq = msk->setsockopt_seq;
+		WRITE_ONCE(subflow->setsockopt_seq, msk->setsockopt_seq);
 		release_sock(ssk);
 	}
 
@@ -1725,7 +1726,7 @@ void mptcp_sockopt_sync_locked(struct mptcp_sock *msk, struct sock *ssk)
 	if (READ_ONCE(subflow->setsockopt_seq) != msk->setsockopt_seq) {
 		sync_socket_options(msk, ssk);
 
-		subflow->setsockopt_seq = msk->setsockopt_seq;
+		WRITE_ONCE(subflow->setsockopt_seq, msk->setsockopt_seq);
 	}
 }
 
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 0352a7ea8960..7c9e5a7cf600 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -963,7 +963,7 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
 		}
 
 		/* ssk inherits options of listener sk */
-		ctx->setsockopt_seq = listener->setsockopt_seq;
+		ctx->setsockopt_seq = READ_ONCE(listener->setsockopt_seq);
 
 		if (ctx->mp_capable) {
 			ctx->conn = mptcp_sk_clone_init(listener->conn, &mp_opt, child, req);
-- 
2.55.0

