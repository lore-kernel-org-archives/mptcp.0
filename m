Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764609;
	b=drczfo8JMEJmGJC/B/neErG1FHyfbol421lqzWuYOu8Vzq0hTjCo+82jvNogv7CgYs+Z
	 Y4lnEJjpRs08/ZsmDC3VEH1Wo+wTZLg8OdkRj1PX2QEpJulOubbewmP60oH29GuapZs8C
	 DguruzjMhKxfrumPqiE7eTypUzdsM+Bimz+u5KsLlEP2RTSa/L+JbEgWEdwgeW7AP5WHS
	 pvQezqpjmx2Ys08hxwU+GvmYDD1kGUY/Ab5eK3E6JWJi+XCzsDExaf14zB6Oz2X/bhMTY
	 jxuNJkzOpdr9VW7Cjm6XEjIpkFinjYEIZwrdAqoP2+HQzuA1AoQY9XxA0NKLHPvx93Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764609;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HWgF4m5Ujp4KLi+5YFSMHJA2o8MM1swX1oV6y6MGmT0=;
	b=FT2MQ5oupYWIxOkKckAnUIy0r/k943W2OumrXADQn8lR5xpaPQuFJIFtQMsC4I+Esp4u
	 R9RqO0wt1/QGHYjkXmC4VfX3JIXTVNj43uFTffyuJrgs/xNRrYpW08RcIygoKZLuGjvrl
	 4equ8+F8nC5s0gY7m0kv+O17DVrkPqSWqY9FnQRJw0NLBpADLFrHUjI2jDlR5gMMkrnzu
	 4Aai+A0nAPu7YtPOP3FC1MCaRkt+0QFtsTrQZLFDIOa6wlm6n60YlciwMU0IUIrNBogDl
	 DYcW/aX8Pg4JA8q+B2IHGbWRMMnPmJGo/XOb9BpxI2qLMioortiOSS2Yw+ECKIUcNAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq4MRRqG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880B0606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq4MRRqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A19C1F000DA;
	Sun, 20 Dec 2026 11:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764609;
	bh=HWgF4m5Ujp4KLi+5YFSMHJA2o8MM1swX1oV6y6MGmT0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Nq4MRRqGplYlvESv4+JWbVKhGIluG21cNsqF1qyO2eqHwwKmvKEroDDkNSTMjXW4u
	 YdBFrHvwYKicsTktvhSQoyFIxcPuIk7do1Lty9MCSfHirDMtqXPNKO2159v8uzdZiI
	 ONuUkZKBvcT2oOjLrpEMW18TaqqmeWWJN1T5SDHfsypHGWftLpngab2DR/VrYpMdYC
	 dRR8AvFjjS2Q3n6LjGmlK73qu+WdYbxkcixq6k7pf1Xot/xEX9m7Gmr3TndHMFA2U2
	 AK/FWTXW9v6AAhti33BmIhyQCu0YJY2OyfOW1UbnAkXM0XhC3rlsgTk3i8TM87OgV8
	 LhPbK+jx+ByTg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Sun, 20 Dec 2026 12:02:09 +0100
Subject: [PATCH mptcp-next v5 2/7] mptcp: no longer fully_established after
 a fallback
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-mptcp-reset-mpj-early-v5-2-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2385; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=lxXk1oYDlf0MM5oWER5lAqDjDxeZm+ZzQ84BZyYnay8=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLLVt/4Umf7R4ULljAtZ3Kfyf6wQLzm0f0vi3YNqAt/dm
 7NcF7Hnd5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEwkyorhf3kos3Bz0q+bbI9e
 /Sy6Oqnud/Ky40/YzTd+kN21ljW27xHD/2renD8b17Vfat11eEPe/8R/vu62P6Im6ap+/x18/fU
 RZQ4A
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When a fallback is done, the MPTCP_FALLBACK_DONE bit is set, which is
protected by the fallback lock. That's good, but while at it, the msk
fully established state can also be reset, to easily prevent some
operations.

This is mainly an optimisation to bail early in some situations: with
the PM, or when receiving an MP_JOIN. This is not a protection that
requires locks to avoid races: the fallback lock and other variables are
there for that.

Some effects are visible after a fallback: the userspace PM now gets
-ENOTCONN when creating a subflow, instead of sending a SYN + MP_JOIN
failing later, and the MP_JOIN subflows still being established are now
rejected with a counter: MPJoinNotEstablished, with MPTCP_RST_EMPTCP as
reset reason, on the active side, and MPJoinRejected on the passive
side.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v4: mention the visible effects, and update two comments. (Clashiko)
---
 net/mptcp/protocol.c | 3 ++-
 net/mptcp/subflow.c  | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..963e4b842cd6 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
 		return false;
 	}
 
+	WRITE_ONCE(msk->fully_established, false);
 	msk->allow_subflows = false;
 	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
 	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);
@@ -4321,7 +4322,7 @@ bool mptcp_finish_join(struct sock *ssk)
 
 	pr_debug("msk=%p, subflow=%p\n", msk, subflow);
 
-	/* mptcp socket already closing? */
+	/* mptcp socket already closing, or after a fallback? */
 	if (!mptcp_is_fully_established(parent)) {
 		MPTCP_INC_STATS(sock_net(parent), MPTCP_MIB_MPJOINNOTESTABLISHED);
 		subflow->reset_reason = MPTCP_RST_EMPTCP;
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 85695fe00cc3..12326aae75f8 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1731,7 +1731,7 @@ int __mptcp_subflow_connect(struct sock *sk, const struct mptcp_pm_local *local,
 	u32 remote_token;
 	int addrlen;
 
-	/* The userspace PM sent the request too early? */
+	/* Too early, e.g. from the userspace PM, or after a fallback? */
 	if (!mptcp_is_fully_established(sk))
 		goto err_out;
 

-- 
2.55.0

