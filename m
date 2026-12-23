Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044071;
	b=njeHmlfv2kjBZlbJhbdDC8sCAKbPWZHSI1nAuxjYB/xcacJY4LLuMpNxROy/dnCDoQ1e
	 GQF56aLMc6l+VgU2fY28yrprv7tHfxGZMYdMH3YOZh2vI5ZGSesv6MvSRAXDbq0a2ERUP
	 tEHB9eNP3qLrxpdtalNjb6NFlFUZpOYEWrBGEM6mQRJRTEUMr+/AWohBjGh5ctV5DyYB/
	 DM0DCnbIElxbOVyGiDYW1Wc7x4fpg8aC0KLWa6+Kd2Nh6VpfHu1VNCo44CFbg0alS73Aw
	 1TTde5Ujv1OCJZfrV+dzQi4nhHr1aeCA9obyzE09X+EUQOhJGQ9WsBVSQkZpcdqgeKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044071;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JkbNi+mRsnQiV/FgLiefe/Pd7vROCPNrQzb1yxvA2w8=;
	b=tYe878MRwymSrSFWPwVDC+tMn48YJJN5Ywso6kO0p9xMAXUJneNAWGRiII5C6OCAN3d3
	 n0YXz1htLjtHO6K3rpfGayGZbbG38JNwIWND6/cdNbVAo4Bi8KfJY1cfxL4s312Q4ChD6
	 sOmx7thHU2VtDN3qRPi/NZy1rxkwKpimHvUX+HIGdRY1tLVqv6q8LqxYJo+SHH7bEZF5p
	 mLpGf9QzqyyVCDtX9hHi4ZZOf5AYDAAqtTHCJI+T98n9paUAnhVjiLa5fLxde1OWBmc/D
	 mea8vSG1dXumfd/UtaW0lQhEckr8vUoWw2hCVH0npeiIuLp2rfDON3JcZM2I4n7WQqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dvIIV/4V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD74606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvIIV/4V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350C51F000D9;
	Wed, 23 Dec 2026 16:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044071;
	bh=JkbNi+mRsnQiV/FgLiefe/Pd7vROCPNrQzb1yxvA2w8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dvIIV/4VvjuFau0TWKGh2F7kM8Fr3e1IeUzGGXjUg+Yhbr3UNOQiGHsHLWTkv5u97
	 AXwUn8KAaQnf9f4qUYKSfyKJjAAZdjQaN9gm82iO7fZtAKpTQoUmBR8vCa4x2fkQjX
	 bgAz1ZY2E7EASUd0ffgpN6NBiMgIu1MXXVS3FRJ7RHCaUzmnN7qKyPYO86VMAktE8O
	 OdSESGsNJm+gYe+qLJRJx/AWf4d/Dlr3ZzQ0jxedleK6LQLDvHFX2Oaj5qiO/DLUhR
	 Db/orL7pgi+EXXEu+k4Qx36/9Dbak+e/mQSxSh0YLmqVRVQ0fET9NAX4scvkrDlcr/
	 60qacclaLNokQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:28 +0100
Subject: [PATCH mptcp-net v2 05/16] mptcp: fix MSG_PEEK after a partly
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
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-5-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2266; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=QPbA8a3OoF2Mr8/FFlZ1FtLgRlWbmLVcpfp1qj1+ZaU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f860TXGS8taSnqu0zuZ/7sGKmzt/zU3f/Knm5N2dE
 3d7HRcX7ShlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZjIrwBGhs0nkoTXSJcbrY+e
 eK25oiRpa/DO/Uoc8V+Su+xlz7gzvGJkmObzSfNo9ELxv1oFc6sNu2f8e9Xd37+0+NXbyGeCU66
 84AMA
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

