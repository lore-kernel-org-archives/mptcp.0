Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818955;
	b=htDh9eKOOv0KgO1Fsn/1jTa5jATkMSa2C73pL2j+fsDEWlJhWbaTvh42yvRPtJXAfwOL
	 oCrmBUYmRrLVyuTmaTOaj67UqbozTMDr25fiVzNltvLhJGzANzETz8Bqi5omKo0YcQXAS
	 3WQdqravJ+q7TJANsAQNDqFdy1RUwTRj2o7QBU4ZmTwhd5hgjtPGfrpu8rqBeXsmJrI9V
	 3MC6Xf1xH2SjhSyqAOx5Ybsrg5g2G5C7rk7KqNSUJZGYYU16QvEaMGwZCZvcBs5YlEI+f
	 fwZPkjwqo2KdSembvCS8+GS2RQo4pT0ERydLMk2PVvXdvnA+qtMjUUNfxeEEe5DuVng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818955;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UF/wp67l0lT8+eK/8F5Z3usBGSwA4oxL6WvfS/v73Cs=;
	b=RckCERXoxhdgpms2X7gE53a+XnEPs5cxpKMXcy4yqOQh/W8qttgZOFq4C1BoDb+tzB64
	 X39CvjSubG74/pQ95eWqCZCc1tbhEUfWybT4ifigi83m9sHvBsCWlDc8itsLPIPkj39pP
	 lIuQMqWD66nleDKYpCE0wPSlW/e9rBSBpX9IrH20tn41QowAoe32uR7lZK72QybkcM1Nz
	 RY9lT/UIIYcVQGxHCpQqA1gv/Rahwgmd85RgB+U0baeUPQqQoOfF/Df2/sV6wMxkNTOCo
	 tGOui/jgNA3tyvfqO+3Sk7Wz4N7HyH4aGIyWLh2iS8dOtgpozg7FDqY82WI2kLvUb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHzrHum0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59754606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHzrHum0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E8A11F000E4
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818955;
	bh=UF/wp67l0lT8+eK/8F5Z3usBGSwA4oxL6WvfS/v73Cs=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=gHzrHum0IZjk6oEVwx7q5o+4ADDHQWQ8W9UqgdbXRkDyMFTYwn9i8eZ4jP2lFFXEL
	 AUdB34Kk0GUhFsItbiPxegoPI6hoORjxxOAO61+Frl6bDSIXFCbVp5Nqammxpm/gsL
	 WepG6RXff11QBQlLuOhIXvaLpOeQZUM9sVEdwePrqH4z8gTFQOFdn8cQi2k3/aO9qV
	 tHLNXTJsmxREJeOryS4df6vBPNLFlKCFk7kFEwm9lzz4b7L9Omx2i8Gxg+387Thk58
	 ltKextr69G3CHverGzGKOrp8qrzhW53xRkXekR+KY3pBYvGLHUu2PxvQEti2LprKkU
	 QcdeD0wYdAcBA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v18 4/7] mptcp: annotate lockless accesses to setsockopt_seq
Date: Mon, 21 Dec 2026 10:09:02 +0800
Message-ID: <4efc6ba1673746f67f5c2a95de51ff03e122db52.1797818330.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797818330.git.tanggeliang@kylinos.cn>
References: <cover.1797818330.git.tanggeliang@kylinos.cn>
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
index 64bd11fd4671..09551f8fc104 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4444,7 +4444,7 @@ struct sock *mptcp_sk_clone_init(const struct sock *sk,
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

