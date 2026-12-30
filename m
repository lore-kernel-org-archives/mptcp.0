Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655760;
	b=KEJ0nPssoxfuf3T9Oehj3d2LTa5U2TkxBRLU89KFhy/RDuwHlOef7RStTZqJm1owpSqF
	 ZiAfnVD4ruEPDP0YXGtmwv+r2r6TVr3fUYV1/XhDZplBy4azttzCDEpJ2dweBE4gdk8s0
	 8ei8ElwDwFu23CnGxD8QuFQiN/7wq0phCxzI/v8cdCOaLhOCOc95zOe1yvtodYSu/o7IS
	 tocsrRDiCmT7uriTooofAdeD7Cr2wkS0QERrly/a49Lec/ok7wwHlqf8u86/dZSNdw0Pc
	 UYi/dUV0NQk/24lQ7Q8LIgOS6X31Hc/JCcY9tqvAGkIZy+5GX6LnZ+G1JB3gIl0cDwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655760;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QRcpxCaXDQ8LAqXKbS7Ycoav5+K5ZmLfVAXE6O0YN2E=;
	b=b4EK91o/sdrCpY+0O15wCuuyXX5Kyi5Wy8M6P/DSvi2RReWfwUIwwQaG2sR9z11b869F
	 +xt5nn9gVyTz9BzpM2AbJ0wysZFBm73g3E7GC+oNivSrfpux2Od9qHYYGn0O8p2QszKlV
	 PpYjL2o+JX4vfkvkxlpS9PGz4yvDahRHXmC0HfBypfK2hOeL9cwQ2f4CM0KCF2re/eLm1
	 X0MksiQg/ojzgfm83HYag9t78f9sffQBojh3qx2M/g4qr4cUPFndZYDBXBA1L/R33qoGl
	 aOhwHTiG/BLmJyqYMyofzy+MubtQJPyoUy4Q+giSpxWScSegMqyTPPGpmWqc2MoeTnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qsznykg6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFF2606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qsznykg6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631CC1F00934;
	Wed, 30 Dec 2026 18:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655760;
	bh=QRcpxCaXDQ8LAqXKbS7Ycoav5+K5ZmLfVAXE6O0YN2E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Qsznykg65XP2i1tyP+TVP5VKWdD9z7Zt8wkgAyoW/HLMbwhida1ZLDtPc3uUScV+p
	 FJIeeuwnbK5+UhYuR5O/tSfl/FJJQRTVd496/rmLD5JSG5JeV8CjTIuPAuVaa07qYV
	 PZdDVF0NNT3MHYXiZ2eMupd8txdMUJ9mSPtQ8jXjOpLT06j9GUtc5pSMVNbn7l+rnS
	 L9SdfcPe2EuFYw6V/9XD8CU/S85RDJMsf0H729L88nN/Ubwn9v7VRS3v4ZSeDNzJXB
	 YUNmx2FJLFXb5skliF7+Ub7Aqwz8v3ngoQ6xpy7JYRCGLFf7Uk1hrAk3gqDTdBcyPL
	 ZMCrybVTCKOaA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:32 +0100
Subject: [PATCH mptcp-net mptcp-next v9 03/13] mptcp: syncookies: fall back
 if token is refused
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-3-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2712; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ec8rq814UsnduxthCCUoYzbgkcyS6r3yls93XWoo4xw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/VlkLrHHZKWlV0+LqlHQLv42S2vjsSLPDzZ18+Ri0
 h5oP7vcUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMJG++YwMXWuc1VcobosQ2tUR
 dHKuxtTJR6eWqLD9/2fIErzH5r/8YUaG7hS1zycnxcyZX/CLLS/HKlb6icNvLt2n7AyOE5l2mvb
 zAAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With SYN cookies, the token of a new connection is not reserved when
receiving the SYN. When receiving the ACK, it can then be refused, e.g.
because it is now used by another connection, or because its bucket is
full. In this case, the ACK was dropped, like the first data packet and
its retransmissions: the client was connected, but its data never
reached the server. This can happen on servers with a lot of
connections: a bucket is limited to 4 tokens, and there is one per MB of
memory, up to 64K.

Fall back to TCP instead, as initially planned according to the commit
mentioned below: the client also falls back when it receives a packet
without MPTCP options.

This issue has been found by an AI code review agent (Clashiko). It has
been reproduced with tcp_syncookies=2, on a host with a small amount of
memory, and a lot of established connections: some of the new clients
were connected, but their data were retransmitted without being
received.

Note for the backports: in v5.10, there is a conflict, because 'err' is
also used by __subflow_init_req(), and MPFallbackTokenInit does not
exist: no need to increment another counter.

Fixes: c83a47e50d8f ("mptcp: subflow: add mptcp_subflow_init_cookie_req helper")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
For -net.

v9: fall back to TCP when receiving the ACK: only checking the bucket
    when receiving the SYN was not enough. This check is now in another
    patch, for -next. (Clashiko)
v8: new, for a pre-existing issue found by Clashiko, while reviewing
    "mptcp: subflow: split subflow_check_req()".
---
 net/mptcp/subflow.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index b285bf8a7d3c..dc4a73d7baff 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -308,7 +308,6 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 	struct mptcp_subflow_request_sock *subflow_req = mptcp_subflow_rsk(req);
 	struct mptcp_options_received mp_opt;
 	bool opt_mp_capable, opt_mp_join;
-	int err;
 
 	subflow_init_req(req, sk_listener);
 	mptcp_get_options(skb, &mp_opt);
@@ -325,9 +324,11 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 			return -EINVAL;
 
 		subflow_req->local_key = mp_opt.rcvr_key;
-		err = mptcp_token_new_request(req);
-		if (err)
-			return err;
+		/* Token not available since the SYN+ACK: fall back to TCP */
+		if (mptcp_token_new_request(req)) {
+			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
+			return 0;
+		}
 
 		subflow_req->mp_capable = 1;
 		subflow_req->ssn_offset = TCP_SKB_CB(skb)->seq - 1;

-- 
2.55.0

