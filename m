Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798782626;
	b=qjbmH7VbcI+E9fLQlk1XpyE0ctVChvwBUw0kbLvashz4lYP5oa6xjecqnr8IbxQmSNj+
	 HfgQR20rP2ZTQQCwig/rywqi3LBKdaDgv6tgs0fYhfaGT59BXd6xymqTN/3m7RxuR/XoY
	 ZnMAvfOwwA/dmgZfJzFoBrg28iVN5HAUn7mF8t6ZRZMpH6B++V7wpVg+2TPMRA7MknD5T
	 BSzZX/GWBzaK+yI+6UPbE03aIxrl5SsuvbKmpEbWWTA9kipZsPzpg7Lt68iUkuW81Fp+W
	 mEeaSchvQR4bnUEhink/grN242SfkCELH4YIlSKhyH238KRrVUAfi/zbcjBPAkC63gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782626;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=1pTUytqc5oWiKiw1gttkV8Obuq8PKPufAbMR67+eTWY=;
	b=1QBQDdpo6IYi+jXbWUq1pET2yQqDneBP9jKoEuKsM6h4WclF6HWq/hCjRMF+TS8VKQgb
	 6ex9hpOBpAM4+PNHbL29kblKialmkH2zcfMKuuaDe/Y9gsBzWRG0l72pZ8lbToVVXRMaG
	 H0OpLL8hgHPPm2IpjQAYHYkCl4eUt8UjL/WT2DBfRkcaTJGZ+GRg7BBjokUFzFV8Fnggg
	 GMZrfMPHqU1mNg7FHWjZ8PlaRmageyrwtrXwJWjQ365/E40N7OB0t7eqfG/X/psmXDYb5
	 WJMEZuAbIpKk9HndnTeuTvW5KSq38WP08Pc7SHm6nMv9a9V0GHhApS9zSBLhzixxeeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.56
Received: from sender6-of-o56.zoho.com (sender6-of-o56.zoho.com [165.173.180.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A255606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 05:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A255606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1798782622; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=M+d+S4umEfMgtdSZ27QQcd+R2gf1Nqr/ZIX4d/l6iNjhEM8vMq16k1K3ZAypelNCoELa2lssSbSUvjNCBOO3t5f2qckWjWkbTwVpKkz0XbtJahe0L73TxuWQe9nIkwCxxkA229b9b5fdogmxntdpOutQo5Ds9yLxPUZ4wn1Rgho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798782622; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1pTUytqc5oWiKiw1gttkV8Obuq8PKPufAbMR67+eTWY=; 
	b=PF8axEVYw+kMfd9SOj0epYyUM779Mf9we6UagcE5zded/33G1ADaNuDqXC95jh00MC8FLofUgnyBLKBfrKm1U8OWypgZhNyGQ0Q9Jn3jCT17Psb9svVZLe5A6JEJm4lAoMLgKlbmffDsNWcOvFGmul1eBAnfYPyqrETUjHsesIk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=kalpan.jani@mpiricsoftware.com;
	dmarc=pass header.from=<kalpan.jani@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=euPgsMQnCruBjg5Kxy92YacZ+8bfiemdnaqV6Iy8/fl3wuEbM9IAI4GeH//cLXWa/y06hjzafb0vT7Kd5kOZ3oTWkeh8WPuQr75UP+lo2tUnSdXU3cKcad8P/RuKQLlQ4HGIDCpPfwMtvvIovLClgSL/wgYbefn/YCXQL6uJ0b0=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=1pTUytqc5oWiKiw1gttkV8Obuq8PKPufAbMR67+eTWY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798782620022380.6433593780439;
	Thu, 31 Dec 2026 21:50:20 -0800 (PST)
From: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
To: mptcp@lists.linux.dev
Cc: shardul.b@mpiricsoftware.com,
	janak@mpiric.us,
	kalpanjani009@gmail.com,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Subject: [PATCH mptcp-next v11 0/2] mptcp: add BPF-owned subflow avoid flag
Date: Fri,  1 Jan 2027 11:19:53 +0530
Message-ID: <20270101054955.401915-1-kalpan.jani@mpiricsoftware.com>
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

