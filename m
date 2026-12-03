Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316513;
	b=Ch5FrdDEZivWqkLw/6p8x62PHPXGQ4kvtN4vZNkGhjpQOtgvNN38AdTs+xqd0svn+1m/
	 kfQCaY3I2y40ybIx+u8gyOFIMedxkwBXj7m+VpnsfU0ZibInx3cXJffwJV02CwQ9kHYx/
	 MgLpgvxiQ4vX1ZejFrJaajVBzk/7/WuVijsCR/lmIjItTjfZV04dxMtv54TLQKsBpMX+m
	 PEdH0bsE0kMqK/didFzDjmvikF1uqu8QoMQZntCfCJlK+QeYXzkCe3o5v0pjag8WRgAhr
	 IlsoPXWWd+bjVneHNXFKnmvRA5X220QtaXX/81PF2iPoF3IcIffhhvNn9DqTl/DlGMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316513;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F32RfQzUJFFpfoGf3Tl6R3cxEniGx9qZhvHO6xsPkAg=;
	b=nqouoVk9nk2m8vQIsLIs9fWRb/NR5lX+L/iD7uDlKk6bTB9qjIwDSEF9Vdc5LDGT7+Hf
	 EyHfdT4rel1+FHvevweVEHNNV5Fdi2yU/QcpK3XmjY5K8+quY+Qly9BhuAk8ZPSXDnSBW
	 hEoPDYRRkFJx+M/i+BVAaEbiR4sQ8a9wLG+bst2pnkc+DVrawzbpmjVCMa83fzx2jNszK
	 ImahpQA+0flurvJ8MIPEKu5gkGTeJj38qR55XN/QqVg3zx/4Q5UKhjKUHEzJrpcv6vC8p
	 RztBpmLQwqC2KS0rqeuXaqpOkIbnq08IU+YVxJHX40duQgX30EHmYQf/b8oumIEtdXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaM+O8Hp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD8D606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 16:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaM+O8Hp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36BF1F00893;
	Thu,  3 Dec 2026 16:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316513;
	bh=F32RfQzUJFFpfoGf3Tl6R3cxEniGx9qZhvHO6xsPkAg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QaM+O8Hp0XRqhpeaUQvUecBUzHcxgDVbKFFmIivHvQFjrZyn/GenKlfHMCB5T0QUS
	 XvxjjKu3vmAiWrYMPxPKAt/3YfEOnX0b56BBZ36+A3XNw/OyNBSyLlO6yEugWKJtPn
	 d2I/h6cxsrG74xsfWE2vHlOMbW5BkSFp7xbZkhj50WeaEuDMdWUvo99VC+KxsA8gUC
	 RX7CBqtfBQpV2nskeIZAOwwVmBFQAdwGtvD02ye+zKeRAYppuTjyfLDQIw7mkh6saI
	 zz4zLVRfjeTulL0tVllkPUQ7bToAhtdJVZGib3rQbc82hLzIXAbo72Pxfa69IUvrxJ
	 IDCV+rCBjpqgA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 03 Dec 2026 17:48:19 +0100
Subject: [PATCH mptcp-next mptcp-net v7 5/6] mptcp: use SOCK_DONE in
 mptcp_inq_hint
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
Message-Id: <20261203-mptcp-fixes-for-siocinq-v7-5-e6d589de9cf8@kernel.org>
References: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
In-Reply-To: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1539; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=+rY19mmWolS58G5COcMpr6kD5fqaj+kLxVG1EdxdBgY=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF50bduqBbqs71pWPW61k7f7bevMnxaO/uN4uTjd8sX
 FK6acmJ/I5SFgYxLgZZMUUW6bbI/JnPq3hLvPwsYOawMoEMYeDiFICJGDUyMmyd3sPJJvF5Qceq
 9n+VceGJj9Y6c5aY3T5pzLT8jM55kQyG/+HZ2bJahdv92hmz9mgUlZWrLGGLDLEu6c+Zcaku6ck
 KdgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

mptcp_inq_hint() checks sk_state == TCP_CLOSE and RCV_SHUTDOWN to
decide whether to return a non-zero hint when the receive queue is
empty. Switch to sock_flag(sk, SOCK_DONE) to align with tcp_inq_hint().

SOCK_DONE is set when a peer DATA_FIN or fallback FIN is received, in
mptcp_check_data_fin() and __mptcp_subflow_error_report(). It is not
set by __mptcp_close() or local shutdown(SHUT_RD), so on an empty
receive queue after a local shutdown, on a closed or unconnected socket,
or after an abortive close without a prior DATA_FIN, mptcp_inq_hint()
now returns 0 instead of 1.

This has been reproduced with a new Packetdrill test, checking
TCP_CM_INQ when reading the last data, after a fallback to TCP, and a
reset:

  fallback_rst.pkt:26: runtime error in recvmsg call: Bad data in cmsg 0: expected=0 actual=1

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v7: for mptcp-next: not urgent, and commit msg: Packetdrill reproducer
---
 net/mptcp/protocol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index c706468d4709..1d330c5d09f4 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2499,7 +2499,7 @@ static unsigned int mptcp_inq_hint(const struct sock *sk)
 		return (unsigned int)hint_val;
 	}
 
-	if (sk->sk_state == TCP_CLOSE || (sk->sk_shutdown & RCV_SHUTDOWN))
+	if (sock_flag(sk, SOCK_DONE))
 		return 1;
 
 	return 0;

-- 
2.55.0

