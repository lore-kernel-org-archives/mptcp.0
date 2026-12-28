Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485990;
	b=zDMo2y1pFXDbwG8gIK2O3cItXYS9StHp2z0FSLmAJo4BrtyrtXznlImheq2GBjj/v9/g
	 YHKFRN48fXf4RUWwNRfTB8gFkT0vUePY1yzR/0w5rYQ42lD9d+3FRm35FsTpdMb91BE7t
	 5pUczaQ5bBMlvTeLjRXErEaFVDlLfmcKG5Gw9SjH9lWvrtkHcEaRWOtH8f8TH789KrYiF
	 GKpJpHB+pGmOGjZIbO6rP5oXNVN2EG3HctuGVYHZAXycNLBR+qbf861HWDVhVur2s7k9L
	 UTAQzUPDJY7ec+p/BY01LZlRL+ZL3XT5FVuKreddQVhg9LlaQb1V6sdNuabnpsiYTiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485990;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JkbNi+mRsnQiV/FgLiefe/Pd7vROCPNrQzb1yxvA2w8=;
	b=gNIkMpmZuvrASXW81Q+JVS4i3GD7FAg3kF/UvtFD//LFTuqIB3jBOt4Z+PuhhsvAOgsj
	 dNDyOql6nGiBxbPzfcT/lfJRr65ZqTemmF6xbN44QrZbias0CxUtcP21RFCaV/s2/zccg
	 /r5Ix2T4uHUNcfIYK7fe8EjC9C0EVYTpiVYUVdZ+gnj1zdq8P573PAlqzZJBpibVYA3Fp
	 cT5c2RNu9y9W6rIC/RArWFB3xQXg51hscNJf4ZSvNlQF3TfEXJZI03iPLNSGsPJhFl2ub
	 HQuzFzs4l+nxOhxBZT2xzeR4DsRVo69ibCkcTHrl62j7nUnEQNRehbhyIbFFgz53IpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUoFPnY5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ACD606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUoFPnY5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27B751F000DC;
	Mon, 28 Dec 2026 19:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485990;
	bh=JkbNi+mRsnQiV/FgLiefe/Pd7vROCPNrQzb1yxvA2w8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TUoFPnY5ziu7b4GUWXaM9f3S7vUClKWHEORtVkJfDcFjpnvQSkyHuo8bGLYy1whg6
	 IcuIsrN81p4lXavP00/srpUyS77L/WQtycRmIZ/0DlVQ0NpNHKGyDVPOgkSal76Yir
	 BJeWVzGwvfwg7qX1MR8faogn+9yBOz2CSU4kuZYoe/sxbOxPJjor04Hlh4DJd/unTU
	 jFiCtn3Jf/lgIcfVE4iOQQSHEjAyDdQsLDii0Izxg05NsuFVkRPahAQ3zCcSYbSRuN
	 W54Y/Ce9awzHx5kNSRoR0qykzQi8Cy+KJWVtX8bMpzEa613vnz1KfVPNLw35JaIPxS
	 SmQqkUPGfOzcA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:48 +0100
Subject: [PATCH mptcp-net v4 06/19] mptcp: fix MSG_PEEK after a partly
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-6-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2266; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=QPbA8a3OoF2Mr8/FFlZ1FtLgRlWbmLVcpfp1qj1+ZaU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtl/7cbT3wye158IxTq78t45uFRKJPfEz55X2in+TZ
 dJUH8iyd5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEwkfA4jw4abGz9Jnftp+/7s
 wlvCjAf3OMg6L3i/0kevNS8tKvZP10JGhgPLDOquX4hnbDr9qcf10eHImcs2BuxWfbHfzLrCJOj
 1AVYA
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

