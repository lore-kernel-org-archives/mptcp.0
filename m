Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943345;
	b=mAUvk6dMSfIk54gggzaluq/SFnRPhDAaBRBRBUt3lNmCj8pTVDDUDGlzlIPWDm7gPGQw
	 9zb+y+pJYjK6WSiwND8vuWo9DgjeUFIOcbD6zFzXzhJ7jQW/uvb8TAHEQKWPY2Y5apShA
	 p9ZYW8fGWQfFHPIU5kET3Hq8tMEB6bPzVRYMct5LzMUrWQke9VItTZaOdIduCG9jEgDI+
	 chBZ5oJ3I2GXLspSl5BpYiZKshL3bnu6VDI8nTk7Xk4jSJmOtoOk0TexKUglltCfozunV
	 R7lMmFsgaOTuJZAregN4g21lhtX0e4qnpy2LH+FkMJwmYLhYz24b2kSRKtFSg2YjSbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943345;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yvWiLIjqiqTplD7qooOzSqE9kBz1r86WXcVL2sgkFfI=;
	b=O3L+Vzv74qRT40nw91jR/hAL7ZJSJv5D6KPBKCeGqfyAoglTkk96rg7mwc7w8rB5sqrV
	 R+8KaIXTfYNtygv5SZpwPux2a00yXWrgUxaZ7YITDoP7DuWb+x3JzFnfEph48LrRWNRZU
	 8xH4lv5ujlGFUaIhxZTpL9Swty0qWmPeSs6AKUbSA2MQZuujHQVrdeoNx0rIL/YzQBDHR
	 Rav/+XgA/cjhtRv+fDfwL/Vdomv+Jn9rRpirZdA8nB5UvFAeYxMaL0cj7x532hlqBACMX
	 sCe4dkFoWe2t1Ljx0FfooBc66RZnvv7E25O+gr8DqjGRV3Lr0s/a1SYtf9l4j8IyQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKL4IRSp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6781F606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKL4IRSp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD641F000E4;
	Tue, 22 Dec 2026 12:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943345;
	bh=yvWiLIjqiqTplD7qooOzSqE9kBz1r86WXcVL2sgkFfI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UKL4IRSpotISoJqmuFultF9KmeHvoL6M/WHro9plsjCOH8pQZRnV1plBk+8bMTaU1
	 6Q1zNzgEYSO3nGWV00zJbQ2ThWx41pjxyBrT4pexZn5X3g4e22J16WOhjzhH8yrpeZ
	 dbQYXbI9PgUtknp0av0+lTa/miAiZ5Msjgts+M5lC8HPYTiRIhxsflfp3r/eK2gtcy
	 X3E6D49/2oig1rJEZ5+de6WNpas2pCOj8E3F+Afk2KLElTacF7OsyFJNfvNqnDMtyu
	 svMGqXixmYb/QHfWZ10AqLv05XE0v0ejDr3NCaIiZGy+8tO9IDEk0rvHpG8TT2t4FM
	 TQXHo8IM0eOgA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:31 +0100
Subject: [PATCH mptcp-net 04/13] mptcp: fix MSG_PEEK after a partly peeked
 skb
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-4-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2266; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=NaTSCx9YZj3tSlMD2oOj8l5ZrVuWwviMH6eE5fRXeqA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1CpS0+56XxJ+tf7qnJsauqDVN/fR/n8fWAjs4K1Wna
 Nuwh+zuKGVhEONikBVTZJFui8yf+byKt8TLzwJmDisTyBAGLk4BmMiH14wMH/73shXESNrfCeB/
 JdkacyP9bseP+PVTz5tv0uCMfC+Vw8jwYl30lytmigk7tdI/3Cxjm8eocXy7VprWqzsLQ+5MWuz
 CBAA=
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
index 14fca55d4619..e5b25cdd8e59 100644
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

