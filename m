Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885193;
	b=Hk3iOOA7mAqR0kUmcl6o0iUW+12wmRBvDivK1t9ijeky1a0auhO+4h0VZhIQkzGm0hK4
	 F0MYentBZ1UGyL48UZVNjsA1JW8n+0hitBHxluSjnxY3HR5C1kEZnl1EZdF24WB6xf8Pq
	 NHV6HBZJucSZyNN6aDstOk3Jg4waj1s85EmMg2BsDtO5wRM8bAox2AWz20sjqUWRm16Rn
	 CgCTKLP8qq/uqWVg72WEdjAi4vLm8OXJu9bkt3swiWpyh5WhujOG3y7m7xZo0w60xtIhe
	 NpO+p1/UYmeAh/Bw4GubyyGWFJg4K5PBHsK6KoUIOQJuG6uKGUgNdboquX/It1ZxiwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885193;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sVLtI8JvEamRsB+LLpfRBhF/Y5ZTA1SXkafcDv7bEqk=;
	b=ecvbu5tLsBfDrorTYgbzy0FcxHJ0Af3Sx5M7ZRGlKnRvTYDhuJ578H7waRhlcRw9euo4
	 0rOjm1XzbGQOmheAsDQ683n6cGnu7jbaqCm8e9kAHY4fepeeJ6Tt+mVwG3t1Yqbk2KnVH
	 eIvU5hT2cco5hRZcuxa4NJO0AXldk487zegwDBvT+SznmB+oVssWqSGhbHFHU+trP9e8d
	 x8kuQ7BuE2eFN2SGaVejF+A/Jksigc58SC0YdsGhg4TWuzO/RIxJUv3m3yFA6T0GdgQjY
	 N/mt87uZ20aky1E2sR0Byq3/mIIuLjTC52uo9QPQFMapCMudMMOwTc8N5i0gdkSXLsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr+tLvHd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9F5606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr+tLvHd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9A01F0092B
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885192;
	bh=sVLtI8JvEamRsB+LLpfRBhF/Y5ZTA1SXkafcDv7bEqk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Vr+tLvHdystgyj2/2ZzKFMWaNuL+V1ezu8uNSrtQpBzARFv24P6PVzAn9iBxMqUdG
	 /QJ14YiIa5FgB3nUC3H18feTpDiLkWVxqoLncyRCNK9h7Koi118nfhMlac62O/0qFG
	 E5CrOwj9jisXDkwwkmDGN2BtPn36HiGqs3SSOxPHZkE8oiLzWpW76I4SHBwjU/8++c
	 01bXsoJ3RDT5n9/5SHeLaxkq4Ld1IrBXCMY+d14e3k/zVfDYtGiewHEgUaCo1lgNZN
	 +xr9YKGfleniP2xfAlVm7TBs5gnB85e1UquAzR1YQZnEjwNvrexcasjrZhewnOLyOL
	 uHf6FNn9GryTg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v16 02/12] mptcp: remove redundant orig_offset in carve_data_frag
Date: Thu, 10 Dec 2026 14:46:16 +0800
Message-ID: <cff35a36f00f7d334ed0be4a15cf8030c9bdf89f.1796884991.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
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

mptcp_carve_data_frag() already receives struct page_frag via its 'pfrag'
parameter, making the separate 'orig_offset' parameter redundant since it
merely duplicates pfrag->offset.

Simplify the function signature by removing this unnecessary parameter
and directly accessing the offset from struct pfrag internally.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index fbc0b1700206..99ac6a61284e 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1312,9 +1312,9 @@ static bool mptcp_page_frag_refill(struct sock *sk, struct page_frag *pfrag)
 }
 
 static struct mptcp_data_frag *
-mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag,
-		      int orig_offset)
+mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag)
 {
+	int orig_offset = pfrag->offset;
 	int offset = ALIGN(orig_offset, sizeof(long));
 	struct mptcp_data_frag *dfrag;
 
@@ -2176,7 +2176,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			if (!mptcp_page_frag_refill(sk, pfrag))
 				goto wait_for_memory;
 
-			dfrag = mptcp_carve_data_frag(msk, pfrag, pfrag->offset);
+			dfrag = mptcp_carve_data_frag(msk, pfrag);
 			frag_truesize = dfrag->overhead;
 		}
 
-- 
2.55.0

