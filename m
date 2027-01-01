Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798783292;
	b=YOAm9FyIBZJF/deADdSW2hWZ8XCZIRaYUFFUAkkaZ0lhiAAWbiar5b/mOXL2QAmL/C8y
	 iESGRGDUTFLGaJdESm6itXTFMT+rpC8QowRr/DY77UM8PmHF1rCbqOnDO5tRUir+B6Tkw
	 shVZMJ2zwe2RasJ8sriKQmI8+1Y0MoTYi47mkLJaaH8yZ++zJRRGF05zEw1IzRiEjPyu3
	 h0Ys9UTruVbLcYwgm7Sx5iwX12HV3STq0HMr0EW+Q/wMgiZ/GHePkwCScSU+L9EVKtdkZ
	 eSfHcXipzlkGywtotvIAa8SgSDeCSxGCib5MTU+9ECOm3ltrJMJ7V3j+uAOjgAJ2iFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783292;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=1pTUytqc5oWiKiw1gttkV8Obuq8PKPufAbMR67+eTWY=;
	b=lVxUi0gkXJO6qem4HF2VkyNi4H13e7DOiSdzmr1SjLlETxG+IssIOe5+R9+0BaxOqcwM
	 AC6yFy72Q3JcLiNcin62fUPyrvpi7/SoqcXcdBkRYuQc3faCJxPkIEH6QOpnMuSVlwsJ6
	 fZAAwasKJZAkFCnsn7YiM93Hkpec8isXXBBPlc1rXOqxhtsaCBy+hQRInJLnKXLlqB7sO
	 4FPP3Pxu9B6XP9tNavbobQp6qHcmvKKKxIT9rJn6jFDrCJ+l25JVeDhdVgbp3Ii7hiMye
	 X91Mm5RFWlLEIwgZpEpI+DFBAJVWdORekJe6OpWsXGNAzyRI5gdDlSQTHnnWBQS6XyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C3B606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 06:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1798783288; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=H4TisqMmTmOXYAk8vFy6qn+VJT2+l/3xzoD5Ws813dd0BTlZRTaJxJ8K5cdLR/sYGijwZNn+CPsnWFcqiNsCRvFEaH9lkZ927KaVpbwNsz9YvuBhWIK+H8xbKFLDnmHYxJVnKh3ue8+2soL+ora3mOQtod9GWZu45eqanZs6CeE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798783288; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1pTUytqc5oWiKiw1gttkV8Obuq8PKPufAbMR67+eTWY=; 
	b=fiGtrjdNli91xmdVeyQzEvc3pQKQDYVBROgODi25BPDb5rz+cFCxas4SmZeKl8E9Q2nGFejkUZJ8Roq4wWOp7nSC4fdjiaxlcByez1mtIxGd6QlW4/QTZEIa406sfJe/xW32z7mo6hXQB4xIXBt0/ryeSyLz0yIOYyY7KN8+pKc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=kalpan.jani@mpiricsoftware.com;
	dmarc=pass header.from=<kalpan.jani@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=Tl79AVyzhJKYp2qC8mG69JOs3V8lggLPwpoc8ecFNvAFhJboySpNydw6VqKjcC/boDJsvHei1KNMQhNe4/XZVfF4yIpNGor7Uku6IoHqH5gnn1gSRKQuLipKTzDJ+LtX0sjjdDpUCSyAi77xuk+7VffJJEI1OmKouFc6rYWGBjQ=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=1pTUytqc5oWiKiw1gttkV8Obuq8PKPufAbMR67+eTWY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798783286446706.3942994570284;
	Thu, 31 Dec 2026 22:01:26 -0800 (PST)
From: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
To: mptcp@lists.linux.dev
Cc: shardul.b@mpiricsoftware.com,
	janak@mpiric.us,
	kalpanjani009@gmail.com,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Subject: [PATCH mptcp-next v11 0/2] mptcp: add BPF-owned subflow avoid flag
Date: Fri,  1 Jan 2027 11:31:03 +0530
Message-ID: <20270101060105.465640-1-kalpan.jani@mpiricsoftware.com>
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

This series adds a subflow avoid flag that BPF MPTCP schedulers
can use to implement scheduler-controlled subflow avoidance.

The first patch adds the avoid flag to the MPTCP subflow context,
exposes it through MPTCP diagnostics, and provides the
mptcp_subflow_set_avoid() kfunc for BPF schedulers.

The avoidance policy is owned by the BPF scheduler. The MPTCP core
does not filter or override scheduler selections based on this flag.

The second patch adds a BPF scheduler selftest. It verifies the
selected paths using MPTCP_FULL_INFO statistics and checks that
traffic is sent over the preferred subflow while the avoided
subflow carries no data.

Changes since v10:
- Rebase the series onto the latest MPTCP export.
- Validate the series against the updated MPTCP BPF scheduler
  infrastructure.

Testing:
- Kernel build completed successfully.
- All 10 MPTCP BPF objects and skeletons built successfully.
- MPTCP BPF test source compiled successfully.
- Minimal test_progs runner linked successfully.
- mptcp/avoid passed under virtme on the updated kernel.

The broader BPF selftest runner was not built because of an
unrelated BPF arena compiler compatibility issue with the
available Clang 18 toolchain.

Kalpan Jani (2):
  mptcp: sched: add subflow avoid flag for BPF schedulers
  selftests: mptcp: bpf: exercise the subflow avoid flag

 include/uapi/linux/mptcp.h                    |   1 +
 net/mptcp/bpf.c                               |   1 +
 net/mptcp/diag.c                              |   2 +
 net/mptcp/protocol.h                          |   3 +
 net/mptcp/sched.c                             |  48 +++-
 tools/include/uapi/linux/mptcp.h              | 141 +++++++++++
 tools/include/uapi/linux/mptcp_pm.h           | 153 +++++++++++
 tools/testing/selftests/bpf/network_helpers.c | 237 +++++++++++++++++-
 tools/testing/selftests/bpf/network_helpers.h |  16 ++
 .../testing/selftests/bpf/prog_tests/mptcp.c  |  77 ++++--
 .../selftests/bpf/progs/mptcp_bpf_avoid.c     |  40 +++
 11 files changed, 687 insertions(+), 32 deletions(-)
 create mode 100644 tools/include/uapi/linux/mptcp.h
 create mode 100644 tools/include/uapi/linux/mptcp_pm.h
 create mode 100644 tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c

-- 
2.43.0

