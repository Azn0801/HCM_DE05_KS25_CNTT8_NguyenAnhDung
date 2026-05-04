create Database ESportsManagement;
use ESportsManagement;

-- phan 2

create table Team (
	teamID varchar(10) primary key,
    teamName varchar(50),
    `owner` varchar(50),
    nation varchar(50),
    yearOfOrigin int
);

create table Player (
	playerID varchar(10) primary key,
    playerName varchar(50) not null,
    nickname varchar(50),
    position varchar(20),
    salary int,
    teamID varchar(20),
    foreign key(teamID) references Team(teamID)
);

create table `Match` (
	matchID varchar(20) primary key,
    timeStart datetime,
    score varchar(20)
);

create table Match_Statistic (
	matchID varchar(20),
    playerID varchar(20),
	kills int default 0,
    deaths int default 0,
    assists int default 0,
    primary key(matchID, playerID),
    foreign key(playerID) references Player(playerID),
    foreign key(matchID) references `Match`(matchID)
);

alter table `Match` add column prize decimal(15, 2);

alter table Team change column nation region varchar(50);

-- drop table Match_Statistic;
-- drop table `Match`;

-- phan 3

insert into Team values
('SBTC', 'SBTC', 'Ba Roi Beo', 'Asia/Pacific', 2020),
('SKT', 'SKT Telecom', 'Kim Jong Un', 'Asia/Pacific', 2015),
('T1', 'T1', 'Zhao Xiping', 'Asia/Pacific', 2017),
('BRO', 'BRO', 'Donald Trump', 'Asia/Pacific', 2010),
('DRX', 'DRX', 'Vladimir Putin', 'Asia/Pacific', 2012);

insert into Player(playerID, playerName, nickname, position, salary, teamID) values
('P001',  'Lee Sang Hyok', 'Faker', 'Mid', 36000000, 'T1'),
('P002',  'Nguyen Van A', 'Lazyfeel', 'ADC', 5000000, 'BRO'),
('P003',  'Lee Hao', 'Leeshjt', 'Jungler', 9000000, 'SKT'),
('P004',  'Ni Hao Ma', 'ChingChong', 'Support', 7000000, 'DRX'),
('P005',  'John Cena', 'Tung Cua', 'Top', 14000000, 'SBTC');

insert into `Match`(matchID, timeStart, score, prize) values
('M001', '2026-05-01 19:00:00', '2-0', 50000000),
('M002', '2026-02-06 07:00:00', '2-1', 60000000),
('M003', '2026-03-15 09:00:00', '1-2', 70000000),
('M004', '2025-11-11 11:00:00', '2-3', 80000000),
('M005', '2024-05-07 15:00:00', '0-2', 90000000);