Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274093;
	b=j/lox4HpFFeCAj3H6StdH8KdgtMYopX6V+pNBOCz7q8jaTt+U+vDyl+H3UIy/xrmx4UX
	 KzvnY+wfQuu1ha66XBgfE0Kv+YqvNHdzkQqppngBt3KdBJtsRE6maj52+qtP7PZMsdhlr
	 1bBMbCRu/l/sei5d4Af6wR7YEmWBEZrwh35qpUyFa8O7NC02+Tnkuj4OLTh4kFML2iOzn
	 /WQTXxABDOfjSsYnz+jwvFoheHDGTvB9eRvBAIrTGRuDNtxK3ey4gA/4M7hKqem9l3Dh+
	 gt+C5VgLsy+Vs+35vQzFWlo8I5/itgEpgk0ZX4at6JHpYM54odH8n6HsWVBaRTSs4Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274093;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BJPMZOfi+cqk+wLTp75HAV4ncTHryMY7+hbP5jKUr38=;
	b=W0R72psM/XVS9uvVEFoHA/Ykx5GnNi9+EEiXXID8rI9jfwkKE1GmKWIlpftmSGK88i9a
	 syxiUNsCQea+4hPh9JCTWFmdR/pj3kmSEd3UlWOPKAo+czKYv6/PkKIY8sL7j6WYvaMi6
	 2UovtRKPGqWFojAFhVa4xzIKDi1n06/aA2U0JT1InTpm/xHECrCtx7oOlxJndOuHuW5iC
	 PMnDidoMdRWLM0jsfjpBEOEbvqLXnV1t0732A0Hw59itaPf3OYryBSEYjs8DoX26juLrW
	 CZovXrP/FQAqueapN2f/QphwezKOLNw/zq+ZGEW1YoG/98sWlf2fGy1O9rEonEL/jaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFVgqD+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC1E606A31D;
	Mon, 14 Dec 2026 18:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFVgqD+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9FDC1F00936;
	Mon, 14 Dec 2026 18:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274092;
	bh=BJPMZOfi+cqk+wLTp75HAV4ncTHryMY7+hbP5jKUr38=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KFVgqD+NL0OycO4jCJ+xYtcOfZ6rfQBg5pQF113EAjg5PExXL+77yCwelwaGSCBIA
	 XQ5Ti9rCpRn+9/XeEdJ/nY47yjBIaxAyJjJAVRBNHEhInMm4Xh5Tqa2GRem8rKtR4w
	 KNodBkCkH7ohqvf9OC+RRX5PCUwX9bH0N16POlpfer/RpuDWgZfuns4BvYjTwqpLSh
	 qGIaE8m4MViR2055FmrPGuijCxlZRGuXxwRkMbXCukCnhK6ICodLaE5zuLUpFOexhG
	 6gf9pt2TRArosRdFqXJw0Mi25YTEIhv2IznuirsAGUmRCkNa+ltFqAZimUJp3XD5l0
	 5D/iYpN3t1xTA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:15 +0100
Subject: [PATCH net-next 05/13] mptcp: don't inherit fastopening from a
 listener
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
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-5-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1679; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=zwADxnSAxBjCAuvVsdiaXZefWQuWYRIul980YWcoGzk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLK++OL7K+rrCvnUTE7iYN2u2PFDQde2JLDAOW/+7L
 FNo/qqCjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIko/Wb4Z5UcPeHQxStPtvIX
 fgo8sChgf2qujOyLbbyyRmr3Up97r2ZkWP2Tt3W+20XvX4yCMxuSKqbk6n+xjJdvv/YrrkhG58I
 FXgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

A new msk is a copy of its listener, made without the listener's lock:
if the application calls sendmsg() with MSG_FASTOPEN on the listener at
the same time, the new msk can inherit msk->fastopening, only set during
tcp_sendmsg_fastopen(). mptcp_disconnect() then fails on this socket:
connect(AF_UNSPEC) returns EBUSY.

Clear this flag when creating a new msk.

This issue has been found by an AI code review agent, while reviewing
"mptcp: fastopen: keep listeners and connections": before this other
fix, these new sockets were mostly reset with the listener. It has been
confirmed with a Packetdrill test, and a debug delay added in
mptcp_sendmsg_fastopen(), during which the handshake completes. Without
this patch, connect(AF_UNSPEC) on the accepted socket failed:

  runtime error in connect call: Expected result 0 but got -1 with errno 16 (Device or resource busy)

Fixes: 7d803344fdc3 ("mptcp: fix deadlock in fastopen error path")
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index a98b0a4abc6f..510e6b02d448 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3884,6 +3884,7 @@ struct sock *mptcp_sk_clone_init(const struct sock *sk,
 	WRITE_ONCE(msk->local_key, subflow_req->local_key);
 	WRITE_ONCE(msk->token, subflow_req->token);
 	msk->in_accept_queue = 1;
+	msk->fastopening = 0;
 	WRITE_ONCE(msk->fully_established, false);
 	if (mp_opt->suboptions & OPTION_MPTCP_CSUMREQD)
 		WRITE_ONCE(msk->csum_enabled, true);

-- 
2.55.0

