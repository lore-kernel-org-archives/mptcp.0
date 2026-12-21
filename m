Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818952;
	b=Zmn87qz/Zycsxb7Hg3NJ/bBtNwGKjl0FDqBe8o/oUFHHhYlcnPYMcmb1nvt5lOou/yQE
	 YD8OXi/WAyAtgNqAKXHqaPhWYBF7tO4nPZwotwEeI6GI1ZRdKzA23u741Pdjl0Bi+T/P3
	 nSrwXhFiRKQkq1HFR1FY+FM6aKvF0fx8+hjYPVfb0oKTVqfNusTUzJVyTzTgPNyqXJ7n5
	 J9Nd0Ev5MyQLG8PC6PpYtebeHhfJHW2AiDuA7yeFly7pexhQ/69QhNDH65MZbElTwADgq
	 hTMCF4ixkdAuEJfHwGgIW0h+pc2sPPvTt06pQNL1v9AHymXH6LrPl+VwCKjxabsdoAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818952;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sVLtI8JvEamRsB+LLpfRBhF/Y5ZTA1SXkafcDv7bEqk=;
	b=Q4m8fN2NSvO8yz2uMEriX8gqa3KXcXU2aKhRk6bMdWnwbZ4B5UeR1n09kDQIclS7+78Y
	 sdLjED5OIHihuHBKmytXMUJbX6kKJn0/Ixyu8Ay6ong4zgwkuFyRnqVOMDHEQOTtm/PY8
	 u+79nJrFd7oue2/Xc/1gmdlPhwjrP79kriGR11MflfkJgQt37ur3CmIc2vmFADYO9fJPA
	 fodJuHmkViDqTWgNUVJ9tbiujC8cD9rtzWj2DTkLESpZu06TQMz5+KDMX4LmAMgAdnS3d
	 aY54djQf+hDth3S/9rMQmM3585UNpGdsnIwEvpubDboU4rTELdDXVNEcjskC+HJuCBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jVEf/JSw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566C8606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVEf/JSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E151F000D9
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818952;
	bh=sVLtI8JvEamRsB+LLpfRBhF/Y5ZTA1SXkafcDv7bEqk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=jVEf/JSwXmhS30lQzKCC9rpwfy1Goe/KCg4V98nhWoKvwhqL8rWPShbTlW5KvzjYX
	 +BVEhtw7Ua+hLQzLABmNek+arYj1WMU7EK2k1evP29KW/gPbizqbiW5Lw5Bp4Gq0Yg
	 N32gx5OCxuarkUShDYy7TkVq5Qdz7q7pndiDH994Zzpg6voJbgyYcTJuA5GJt3qaC4
	 rK4o8Fw2R9kDhxz8/pedL/Myn/sx/QrY6TJ3P0NN/X4y1JjegjTPUXRzg2FnfU3zBw
	 8ojRzCBszhJgvtRjY4fYYVTaneQDKvViNP09WCWuwOH9/iHVKLgAmPwssiEKbw7ad5
	 qTP5Z4BWcWpoA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v18 2/7] mptcp: remove redundant orig_offset in carve_data_frag
Date: Mon, 21 Dec 2026 10:09:00 +0800
Message-ID: <5a5e20c280d2fc229c05c04cfd37c29d4b1bc5e6.1797818330.git.tanggeliang@kylinos.cn>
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

