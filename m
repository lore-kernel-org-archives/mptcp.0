Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818956;
	b=AQTWcp84jKq5E7IJMUYgVpa6nb3YJ7QrPqRrl6d/IFAZ8nA3GuUbQ/iz9fK1lFJVyV54
	 5AmrUcQeWt6Aukc9C/Absb+hFB5ccKeeDFnN9pRj5Dq1aa+WQCvSjnLQRQ7Q9jxi6WevR
	 mbySMkBWhXwpqFHCOu0RsD1lL68kJkhrwtP9rZy6GnA/bSsPWAhkwUco2lmDzNLjMO/uP
	 SmnngfdNgg+i11lvUZn2nSxv6AV+Nbb1uKhDJiBufMBqRWEb7y01wnSw7k7SFc8/6vKxs
	 2cwsItn/JwjOvi/qwpNrChbtnAPn8DznOYTqvR6CkiBtpJDIyBbgarZ35MENIw4Uo4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818956;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F9Uv2ImITuLMnR8x21sJQ7iO6mUaabnGyEo5TXFyQoU=;
	b=GsprgLbrK/LgPXaJh6Ve+koQ4JjDCqxFQhOkMS1kL+REO9+F4SLLFBg221XeaSdqTIdS
	 IieVOtCcQunQ7F5pWFvl7SOZdwRuoXVqFboTs5pZqvFLwcaD6UQV0+NsFvT7tVDnVyAgP
	 jjRBJqlKDaVli0319QiiedvDia+gHbQDUpbTZEMUWJkF7xt4rcIA0DHnXfbvUZa0e7b83
	 +gJxnnuj2DQI0/5GYdYoGU55cm6FG19lMcm8kfgNNi3e3wZrGyTF+z8/yK2JGdjo/Y42k
	 N/U7ScDzlhKUOzRFpxZZl8oxlZrmh+dUYsuH/cjhQgSjek6yV/uWoErXd3ZkxgXoI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nej+P9Ug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F57D606A333
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nej+P9Ug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B394E1F000E8
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818956;
	bh=F9Uv2ImITuLMnR8x21sJQ7iO6mUaabnGyEo5TXFyQoU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=nej+P9UgTV7trEfCqGzgM7EJNpAPedMkoOOSp7wsk038W7txTxn3EiyCB3EpmS05l
	 oiTMBl+6rP+aEe/98X/OsS0k7NjpbAzNeqbV9aGJdJke+FWreiMnFNYIyXz8QZHS/i
	 vnXEi+BAyDhDBk5g/RrxArFhCT4td088E1HbItUgFXRqSfhTmGLoFOt9w23TRAOjok
	 TmV8QRxyw2odMMIA69Wg+7J+9kAIVCFTN76+Kl46seWO8rfp8aX49UmsL2a/vJ/HSv
	 T98zErmU2udiMgCQP3KOJSorDIo6t/+yx7cgXYng0SFAcLRpeD9Tem+JnM/qheIOtm
	 Is3tTzEoUrc+A==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v18 5/7] mptcp: handle so_zerocopy in setsockopt
Date: Mon, 21 Dec 2026 10:09:03 +0800
Message-ID: <464998ff26e6f6425a3cc71209ecad0f2ce8ef35.1797818330.git.tanggeliang@kylinos.cn>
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

SO_ZEROCOPY is rejected by MPTCP setsockopt with -EOPNOTSUPP, even though
mptcp_sendmsg() already supports MSG_ZEROCOPY. The flag is never set, so
MSG_ZEROCOPY always falls back to a copy.

Add mptcp_setsockopt_sol_socket_zerocopy(). It checks that val is 0 or 1,
sets SOCK_ZEROCOPY on the msk, bumps setsockopt_seq and propagates the
flag and the new seq to all subflows. Wire SO_ZEROCOPY into the SOL_SOCKET
dispatcher and drop the unsupported comment.

sync_socket_options() also copies SOCK_ZEROCOPY to new subflows.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/sockopt.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index 76d87e5444a9..cb9cc54f6a52 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -185,6 +185,31 @@ static int mptcp_setsockopt_sol_socket_tstamp(struct mptcp_sock *msk, int optnam
 	return 0;
 }
 
+static int mptcp_setsockopt_sol_socket_zerocopy(struct mptcp_sock *msk, int val)
+{
+	struct mptcp_subflow_context *subflow;
+	struct sock *sk = (struct sock *)msk;
+
+	if (val != 0 && val != 1)
+		return -EINVAL;
+
+	lock_sock(sk);
+	sock_valbool_flag(sk, SOCK_ZEROCOPY, val);
+	sockopt_seq_inc(msk);
+
+	mptcp_for_each_subflow(msk, subflow) {
+		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
+		bool slow = lock_sock_fast(ssk);
+
+		sock_valbool_flag(ssk, SOCK_ZEROCOPY, val);
+		WRITE_ONCE(subflow->setsockopt_seq, msk->setsockopt_seq);
+		unlock_sock_fast(ssk, slow);
+	}
+
+	release_sock(sk);
+	return 0;
+}
+
 static int mptcp_setsockopt_sol_socket_int(struct mptcp_sock *msk, int optname,
 					   sockptr_t optval,
 					   unsigned int optlen)
@@ -213,6 +238,8 @@ static int mptcp_setsockopt_sol_socket_int(struct mptcp_sock *msk, int optname,
 	case SO_TIMESTAMPNS_OLD:
 	case SO_TIMESTAMPNS_NEW:
 		return mptcp_setsockopt_sol_socket_tstamp(msk, optname, val);
+	case SO_ZEROCOPY:
+		return mptcp_setsockopt_sol_socket_zerocopy(msk, val);
 	}
 
 	return -ENOPROTOOPT;
@@ -352,6 +379,7 @@ static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
 	case SO_TIMESTAMP_NEW:
 	case SO_TIMESTAMPNS_OLD:
 	case SO_TIMESTAMPNS_NEW:
+	case SO_ZEROCOPY:
 		return mptcp_setsockopt_sol_socket_int(msk, optname, optval,
 						       optlen);
 	case SO_TIMESTAMPING_OLD:
@@ -397,7 +425,6 @@ static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
 	 * SO_CNX_ADVICE is currently unsupported, could possibly be relevant,
 	 * but likely needs careful design
 	 *
-	 * SO_ZEROCOPY is currently unsupported, TODO in sndmsg
 	 * SO_TXTIME is currently unsupported
 	 */
 
@@ -1683,6 +1710,7 @@ static void sync_socket_options(struct mptcp_sock *msk, struct sock *ssk)
 	}
 
 	sock_valbool_flag(ssk, SOCK_DBG, sock_flag(sk, SOCK_DBG));
+	sock_valbool_flag(ssk, SOCK_ZEROCOPY, sock_flag(sk, SOCK_ZEROCOPY));
 
 	if (inet_csk(sk)->icsk_ca_ops != inet_csk(ssk)->icsk_ca_ops)
 		tcp_set_congestion_control(ssk, msk->ca_name, false, true);
-- 
2.55.0

