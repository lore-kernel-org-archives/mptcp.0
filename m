Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952468;
	b=rsxt/VnwvBpvwDHuR1MGR2za/7toKuleGlG9wMyw8HH5rKKInEMBO7LGyJTH0+lnhzTl
	 WkFdvtsgh1QmWajNWYBymicTU1j0BQLgVdiHPlISjX1USqAEFhZu56NxThtZU/2e4WroD
	 peAF56Oo/tXd7le3Xoe5x9C9muHPmo3DuuCxhn9EN7Pkx3WFLn6WVfK5qqY0SYN1QDCTk
	 pait8dbF5JDfwBeEKYAGFWz23eqHhfvu0nKdGD9I35xbT1+iu6vxoviQVoIDeRbW0AnP0
	 lpGdUxB/yqT++JbhXK0SDwnWDIwaNZwmR6mfqpmH0WNIiE8LUp57ceeqe7PiUk48TRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952468;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bRx0k5SIMN5mf0SjaPb9yYgwfCIAstQgIBP0+GdJxJg=;
	b=l/hvI3Zm4ROOK1uvg3E6C4cg3Lzps7FeGnEhQFqFfDVpCiR0HRwLxV5Z+fEXu0mXsJ1B
	 cSRXziqzueKDgvCriaRVM6n3+M/WiDCGpteqLgnoGA1JoBnUXMlIy6+YsLjg7eiK0Oh4Y
	 ZMDKRmHp7TBcPCL/ZjsUNqhB+dxX4FvJojmRouDCP4f8/IEUktT82QSs1WJfzwTRUDjWd
	 e+WdL2nUSXxYwhlapoFlDayHLf4TjDF6jhWNhduNBE+BWk+BDx3vtqVYH1kcBtYDq0XsQ
	 McLYEoCIEy2EPf0fBAZIfDJWes7HwXujx6semOlb6Zxv156GsBrS1e3o1NW4cabXSmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9MiLo7f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31406606A336
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9MiLo7f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74B021F000E7;
	Tue, 22 Dec 2026 15:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952467;
	bh=bRx0k5SIMN5mf0SjaPb9yYgwfCIAstQgIBP0+GdJxJg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=R9MiLo7fbXNh/3gEVZi9WQE91R77XQceA0MhZMP3yb7AE4HANDyXhBDnm7Db1WX0g
	 5uIipx8CSZASjqhMd5vLO+teI4c2LlULWZXjwTssCZ3lW1uBT7DxvOFgMWaz92gnL0
	 r75iZ5k4GOvCOVSf6hujNt1XjMdNJfcHPCh4pHs5npLMcoyf4nCbVBw10iyDJNVAyC
	 uOW0y4F/EkXF8kkFe6IN+3prYr5IZf5GiesmLngAd7QNKg0SCV0YfWylkMojRSF4+a
	 SfeNkNXZBpogkiF2WKuoDEpaHOA+Gg1U5jraXyRT8Q6k4bWuds3bMHEwjZnyLKUU39
	 b0DWonLEiVeBA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:06 +0100
Subject: [PATCH mptcp-net v8 05/16] mptcp: pm: userspace: ID0 is not part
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
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-5-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1851; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=iVqX96FGqGvS1wmTQvzWw7NhIsBiMQRnAEQnlMdalS0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jh+tux4vpPCL50FB1WfGhH2rFk1Ren6/bNfM6AMeZ
 yy3MO2e0FHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjARhxWMDE1GKqllimaJrm4u
 tXEOfYV7P/jnv7tnyJF1JDtI423KKYa/YgWJSVZHWfXStkzXKj+a8TZ1otRMv3NMEgwtTu2yyzc
 wAQA=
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

