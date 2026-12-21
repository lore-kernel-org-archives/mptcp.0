Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851151;
	b=Qf/7obwLvqA3cLcJCcOC2BIwqmE1mH9Tcyz6rs7OuPxB/zjzw0CVB45hIvpeuWD+ZEdP
	 lJ1f0/7J3f7Tjaw6n5CPcBjiUJqlkbQc73s18LaGbra5UK0A5GBRiM6HXwSqmvNDhvTcF
	 wjqwGHpAMTjDl/MTgRB7tu1Z1k2b4SKa/sgK5N1nTkG6mR4iTRA+yOOGky2J94deEJ0lS
	 pSEfzg+FMfKgnPYI7V+ZVwTYXkLUVI6VxZ6lxDetc69mJM9IHrNEoQmdMkuuGmQNMhb3S
	 F5dxfwKnCnCi8iUsm0dpVYQ2X6FY95CNz+ruNILEamv9sweD+QOWxhg8U5t3+pXudYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851151;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bRx0k5SIMN5mf0SjaPb9yYgwfCIAstQgIBP0+GdJxJg=;
	b=vO1c2A5FvN+UjKRBDhjuOU8LbM/Jzn8yigCF0Zpg2Bnst+nH8oBqfRXGpWxIsCHbIdI1
	 HFeAI1MhF9x+5LgaUSnmPYNVQTE+GlYv1lVDaPzDN0fColxastm+1qB4JnyPe6JGOTrdh
	 OaQT9zGVtp6TeLSqz9uljSljN29ppy1sakAOB+5AZr9UI2n+5qybrbEOvldVKjSORCS4n
	 NoArk/OibQUJbLVYWAKuFkvHu0VIbapsiMPttMZ60OvKPLP9hClrtLy4uy4kCQbqlHbRZ
	 KFopweB1oYp9LBdMUJ9aQVDFWexM6+vql98VRRHGKvtxrBlcVnHYm+5lzTK00PmlTVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQtNGMAF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1565960A2631
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQtNGMAF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A531F00AEA;
	Mon, 21 Dec 2026 11:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851150;
	bh=bRx0k5SIMN5mf0SjaPb9yYgwfCIAstQgIBP0+GdJxJg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WQtNGMAF8YHsfF8Rmx5RmF5KHqADTqteWVWfjn66J9BKXbB18c3Gxs6nVkOTzv3O9
	 aSodCeWaJTO/++DHxEjqiuw9oxLc1FTLnN0iOF0x7UbIruhC1EUNIPAJ+phUBjv3AO
	 +FXPdo+H8S0B3m535tNRjghCDgy3itm8nyEbsRynhu3C3aOYzkTvRpg8yt/x9mpyI4
	 oNpWeDcxxMSY2zMfeGAppNBRARUXuCOazDVjRisDgxar2mY2Zgt0eoC3hPsZoPdleM
	 +slQhnUKbokkxyyNL0oZYugCKbWI/H3iygsonNUVcdrTPqnd43D235hTJRa4vE7AJn
	 Ell938Ulfqrsg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:23 +0100
Subject: [PATCH mptcp-net v7 05/15] mptcp: pm: userspace: ID0 is not part
 of local_addr_used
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-5-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1851; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=iVqX96FGqGvS1wmTQvzWw7NhIsBiMQRnAEQnlMdalS0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI1ORgOqbQcvX+JK4Txz4reY8oymy5+MZrY5udeGml/L
 +rUtCNHO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACZyg4nhrwSPwwkVze8nWoUU
 6hRua01/ZrNqq0/Bd0n7c4qLeWV2nmP4Z+UwJVZ0Y9UkAZavfCvVbDaKM//m3pS5RbrYRUmx/+4
 fDgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The PM's local_addr_used counter doesn't take into account the ID0,
similar to what is done with the in-kernel PM.

The ID0 entry added when the connection is created is not counted, and
it is not removed when a subflow is destroyed. When the same entry, i.e.
without a specific port, is added later on -- e.g. when a new subflow is
created with the ID0, but the initial entry could not be allocated, or
has been removed -- do not increment the counter either.

Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Not fixed here: no decrement when an entry is removed with
MPTCP_PM_CMD_REMOVE: pre-existing, fixed by a following patch.
v3:
 - split from patch 1.
 - do the same check when incrementing it to avoid a "leak". (Sashiko)
 - use a new dedicated helper, clearer.
v4: move to one line when declaring is_init_id0. (Geliang)
v5: no deletion part: ID0 entries are no longer deleted there.
    (Clashiko)
v6: clarify that an ID0 entry with a port is counted. (Clashiko)
---
 net/mptcp/pm_userspace.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index f651e636984d..fd460e7385c4 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -105,7 +105,9 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 
 		e->addr.id = id;
 		list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
-		msk->pm.local_addr_used++;
+		/* The initial ID0 is not counted, like with the in-kernel PM */
+		if (!is_init_id0(e))
+			msk->pm.local_addr_used++;
 		ret = e->addr.id;
 	} else if (addr_match && id_match) {
 		ret = entry->addr.id;

-- 
2.55.0

