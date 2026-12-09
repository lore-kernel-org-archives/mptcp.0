Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810430;
	b=xj2/m40zU5zWRo874R+0Nof07pAqsdZnwbdDbUnWSxQgPbm2xYqN7ePwaUIvaSjDhimE
	 Llk2RLwgMb+xdaxYsp4k1SOtk+KVve6wSDvBwTZNJsq7jKXPYCMG4rV450AcRlFjJ5pz1
	 gMc92EUDt8PncXRK5bkqUjfE/L2Z4vDgtYTYiTJB3sL2/j2Ha8ttzU4rWFDndwXRBOF7o
	 oonFVa6hnhE6m5WQkdvlSGrpp25f3IeDO5QX8z3PxYzE0gp83qctDGM4xx834bLZBkJb3
	 uN7r1yfcXehEFXsp8/555UwiQw36VigTQt332crJudnARTgm0H0kSDrx4W1xMLmRqcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810430;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=MxnLxfKUOMzBiwbZ1O8Ziq7fmz0WVbNNRuv3Hodlo8U=;
	b=VcK5koG30b/caM9fU3P8wH3rF0gyBlZezWkJo86g5pllq2jJyTwu7InneymFsXRUF78u
	 7gRFeeBNL0fLZRvqhZV3nz0ISZUasHJgfQBnztL1HmYz3awJHn85y3c8wCexdEyJBMdip
	 BtZXk1li6e9BK0y4Nu3drytFVyALWd6rXKM7xK4i03FQLUblDwSC8gv/xEKK+f9EDbAbd
	 rfhR0RQ8PL84NdEm1ZyKDTjLwhAS74MtbPKvmL5N9f8UxqiSHZ88Da/hhyqiIvNO9cIdw
	 kL9P8C7J8/mdCAK676Tb2fitaLWw9GQveKDlqDD61pLXPmE0L3VZuwM7WfJVx2k9NLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.52
Received: from sender5-of-o52.zoho.com (sender5-of-o52.zoho.com [165.173.182.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D735606A682
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 10:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D735606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1796810426; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=YkV/AZCSjGYB6gmnaz+Yfoh6do51VkNIaoXrdLpePtzLlzGgSMNSh4hRz2G/EmXfPd1NpPxzbqkQvnvRYH2lKXmrqjc660ayE0aGjJgildY0M4kbdFHDz1rKIEeVKrrdSmAjDqLfcK0uBeQGiaL/8jQAe97/mZBCqvVnLswtjDw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796810426; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=MxnLxfKUOMzBiwbZ1O8Ziq7fmz0WVbNNRuv3Hodlo8U=; 
	b=Phh4ZpPUZlEE0g8eJ0zgra6/3xlyKhh+QXX2dAyve6JjDRSyFhNJ7QI29JSFnRr0g8FRETlp5hk9rfZZ8dBTnm/SfYGmjqDccwdCXQKwLi4TODKCH6JHnFcDGdqAbKik/8cxcFJ1Qp0fFKoMz4FIM1hJ4hNkaSvoNBU6rAkdfRI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=kalpan.jani@mpiricsoftware.com;
	dmarc=pass header.from=<kalpan.jani@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=f2s+dsWOzbCgvGlF3DifUzF/jeXEeMJbvIkKaHHoYy6a0GWPuAVUXCfWQJ49YJpr+mg3g+NxNQ4spLEse/l+bHPZPWrJc7RWI2emZGeosGVUf74p/B8pz3WDk/AYFwJR113rRNiUYseJbN6MmuWbolhT1SlVlJ7OPviWrxe7+cw=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=MxnLxfKUOMzBiwbZ1O8Ziq7fmz0WVbNNRuv3Hodlo8U=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796810424047736.5883499988063;
	Wed, 9 Dec 2026 02:00:24 -0800 (PST)
From: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
To: mptcp@lists.linux.dev
Cc: shardul.b@mpiricsoftware.com,
	janak@mpiric.us,
	kalpanjani009@gmail.com,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Subject: [PATCH mptcp-next v9 0/2] mptcp: fix BPF subflow lifetime issues
Date: Wed,  9 Dec 2026 15:30:07 +0530
Message-ID: <20261209100009.1798191-1-kalpan.jani@mpiricsoftware.com>
X-Mailer: git-send-email 2.43.0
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
X-ZohoMailClient: External

This series fixes a NULL pointer dereference and potential use-after-free
in the MPTCP BPF subflow handling code.

The first patch addresses races during subflow initialization, fallback
and teardown by ensuring safe access to the subflow context and parent
MPTCP socket. It also defers releasing the parent socket reference until
after an RCU grace period.

The second patch adds MPTCP subflow iterator kfunc declarations to the
BPF selftests and updates the burst scheduler test to select active and
backup subflows correctly.

Changes since v8:
- Add MPTCP subflow iterator kfunc declarations to the BPF selftest header.
- Update the MPTCP BPF burst scheduler test to track the best active and backup subflows independently.
- Prefer an active subflow when available and fall back to the best backup subflow only when no active subflow is available.

v8: https://lore.kernel.org/all/20261202120552.1973095-1-kalpan.jani@mpiricsoftware.com/

Tests:
- Built the modified kernel objects with W=1.
- Built the patched kernel image and isolated MPTCP BPF test runner.
- Ran the MPTCP BPF test group under virtme: all 10 MPTCP tests passed.
- git diff --check passed.

Note: The full top-level BPF runner build could not be completed because
the installed Clang 18 lacks bpf_addr_space_cast support required by
the BPF arena sources. The isolated MPTCP test runner built and ran
successfully.

Kalpan Jani (2):
  mptcp: bpf: fix NULL deref and UAF in bpf_mptcp_sock_from_subflow()
  selftests/bpf: add MPTCP subflow test support

kernel/trace/bpf_trace.c                      |  2 +-
net/mptcp/bpf.c                               | 16 +++++++-
net/mptcp/protocol.c                          |  8 +++-
net/mptcp/protocol.h                          | 15 ++++++--
net/mptcp/subflow.c                           | 38 +++++++++++++------
tools/testing/selftests/bpf/progs/mptcp_bpf.h | 11 ++++++
.../selftests/bpf/progs/mptcp_bpf_burst.c     | 37 +++++++++---------
7 files changed, 88 insertions(+), 39 deletions(-)

--
2.43.0
