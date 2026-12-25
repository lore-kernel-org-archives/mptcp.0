Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201490;
	b=1dH0lc/dDx6EnI1B6n1nl0lIz8w7Sirm2RPtpSyZbb0gn+PPnp3AlRtN99acOm+XIW66
	 0NCwu+W2Kw+sCqUBGJWwIvlcBQ6B/bg52zi3Ovg156rGWbVFhI522LxQyPIAXKpAsHcFF
	 a5gWc6pnRmOoyrCKC1lJstBkgKjnHQIHTYcEXeR215zpVlY9hUH6f5DquvsNJkTznysdf
	 cZaIcCAc/nITu6nYXGZ5uBxYmfzl8fnkREuU13r5Tqveez/WQ+rTC/huL4fhFKPCIW7CP
	 b76TNnZoU3QpSOn5eCPcvBy1nV9AUI4mWalcQ2lZPbDFzThbFhvcsMqv3Fedvz/9EVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201490;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JkbNi+mRsnQiV/FgLiefe/Pd7vROCPNrQzb1yxvA2w8=;
	b=GAF5oAMyUV8baRtNx8C9mpy3MQ1gtaAIuDBeHwkqDK8VkRzHBC9L52djCPkR3oE0UJug
	 ch/+EJD0DIhRwONs/E165MZklQl4aOfbRY4vmJRCI6FU2H3JyMecx9LmyD2Vk5ctK1xb6
	 6Cr89iOtxULxXX0ulfIuCU0N5h/9zvUKI76dS6FEmoY+ZFd4HJ83l0Wbv3Z98WKA8RSRd
	 1YDOxCDlhyLsm4JCu8oNSA7yNTw2q//jSvtFghmTaCQn7As6yh1zJk/Ifz60rcMibfPvd
	 dNcdOBUJkN5AYjvWYYs1wNLiio1sC/HVFr4qFiYM+NKB678CYJv1t/deYssIrOZz/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2Kyecyr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876FD606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2Kyecyr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCAA51F000DC;
	Fri, 25 Dec 2026 12:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201490;
	bh=JkbNi+mRsnQiV/FgLiefe/Pd7vROCPNrQzb1yxvA2w8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a2KyecyrattYhsQxnkDKBOc5h+ffP+cum9DS5r+jtBJYhCjGgMAFOKD3DCZ0lC5fd
	 xz0jhIJkOU1TCZXnVrWMfoci5g6/23e9p8/LWQllzUfamPMr8N+4SbCu64nnNPwUIB
	 rfA7nQiCpYjubztfSCNxnozGkKaa6VrGfsdYKmLZ1hj5xgINMxWF8aoLKvMOv1Do7x
	 vQKLdbZEjJmvtRunjmbkPp7eYGf/7OK2tARY2c/+hpq4AqR6kDhtmpSXkwNCLIM6JX
	 G79KLWmZ4Ql71D5a1tey5sM5X8BK6k93f/EKo5JpodRuJ6bL5HWlIoLH5LGaPdXfbW
	 /2JPLwZKCyjjA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:10 +0100
Subject: [PATCH mptcp-net v3 06/19] mptcp: fix MSG_PEEK after a partly
 peeked skb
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-6-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2266; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=QPbA8a3OoF2Mr8/FFlZ1FtLgRlWbmLVcpfp1qj1+ZaU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1Ehq7uWz/2p3SOm358/jz8nWJx5avY7vGt4ltpafra
 27mudXNHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABPRkGH4p2Q1ISDNQq5F1+bL
 /qkPeEMfqNx2YpM8d3f9Pc0Vj2QCQxj+SphJhjNMrtvd/uJQAO+01UqpOcUzCu/uOuAmfdlHSus
 jOwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When recvmsg() with MSG_PEEK needs another pass, e.g. after having moved
the data from the backlog, the data already peeked is skipped. If this
data ends in the middle of an skb, e.g. the last one peeked, extended
since then by coalescing, the following skbs were skipped too, entirely
or partly, because the length of the data skipped in the first skb was
not counted: the peeked data was then corrupted.

This issue was likely causing a subtest from mptcp_connect_sendfile.sh
to fail, e.g. on NIPA, with a debug kernel. In the "saveWithPeek" mode,
the client saves the data peeked before reading it: the received file
had the same size, but not the same content.

  # 46 ns1 MPTCP -> ns1 (10.0.1.1:10043      ) TCP       (duration   264ms) [FAIL] file received by client does not match (in, out):

The root cause has been confirmed with a debug patch holding the MPTCP
socket lock for 200ms after the first MSG_PEEK pass in recvmsg(): 1000
bytes are peeked, then 1000 bytes are received and coalesced with them,
and 60000 more bytes in other skbs. Without this patch, only 60000 bytes
were peeked instead of 62000, and they were different from the data read
after:

  peek repro: peeked 60000 bytes, DIFFERENT data

To fix this, count the data skipped in the first skb, so that the next
ones are not skipped.

Fixes: 8e04ce45a8db ("mptcp: fix MSG_PEEK stream corruption")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v2: new, for an issue causing a flaky selftest

Note (Clashiko on v4): the 'Cc: stable' tag is added when sending the
patch to netdev.

Note (Sashiko): a peek racing with another reader consuming the same
data is still not handled, as before: TCP reports it as an application
bug.
---
 net/mptcp/protocol.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index abaacbfbf07c..e1f8da8fbf7f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2297,6 +2297,7 @@ static int __mptcp_recvmsg_mskq(struct sock *sk, struct msghdr *msg,
 			delta = copied_total - total_data_len;
 			offset += delta;
 			data_len -= delta;
+			total_data_len += delta;
 		}
 
 		count = min_t(size_t, len - copied, data_len);

-- 
2.55.0

